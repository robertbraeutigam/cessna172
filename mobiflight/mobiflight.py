#!/usr/bin/env python3
"""Makes the MobiFlight files of the cockpit from each component's spec.

    mobiflight.py [<out dir>]        (default: mobiflight/target)

Every Arduino Nano running MobiFlight has a spec next to its page,
<component>/<file>.mobiflight.toml: the board (its name in the
Connector), its devices on their pins (the page's wiring table) and its
input and output configs (the page's datarefs and commands). From them:

- <out>/<board>.mfmc, a board's devices: in the Connector's controller
  settings select the flashed and named Nano, then "Load config from
  file" and "Upload config";
- <out>/cessna172.mfproj, the whole cockpit (X-Plane): one config file
  in it per spec, labelled with the board. Its configs are bound to a
  board by its name (the serial is a placeholder), so the Connector binds
  them to the Nano of that name the first time it opens the project
  (Extras > Controller Bindings shows it).

The formats are the Connector's own (MobiFlight 11): an .mfmc is the
board's XML (Firmware/Config.cs), the project is in its JSON schema 0.9
(the last released one; newer Connectors migrate it on opening).
Checks: pins exist on the Nano and are used once, A6/A7 only as analog
inputs, D13 never as an input, device names (16 characters, no
.:;,#/|), the Nano's device limits and the size of its EEPROM config
(286 characters), and that every config names a device of its board.

A spec (TOML):

    board = "Throttle"              # the Nano's name in the Connector
    # units = [{board = "COM1", n = "1"}, ...]   one spec, several Nanos:
    #                               every "{n}" in a string becomes n

    [devices]                       # name = {type, pins}, names <= 16
    THR = {type = "AnalogInput", pin = "A0"}          # sensitivity = 5
    PTT = {type = "Button", pin = "D2"}
    TRIM = {type = "Encoder", pins = ["D2", "D3"]}    # encoder_type = 0
    CARD = {type = "Stepper", pins = ["D2", "D3", "D4", "D5"], home = "D6"}
    FLAG = {type = "Servo", pin = "D9"}
    LED = {type = "Output", pin = "A0"}
    DISP = {type = "LedModule", din = "D2", cs = "D3", clk = "D4", modules = 4}
    LAMPS = {type = "ShiftRegister", data = "D12", clock = "D13", latch = "A0", modules = 2}
    MUX = {type = "InputMultiplexer", data = "D2", select = ["D6", "D5", "D4", "D3"]}  # S0..S3

    [[inputs]]                      # a Button, Encoder, AnalogInput or
    name = "Throttle"               # MUX channel (device = "MUX", channel = 0..15)
    device = "THR"
    on_change = {dataref = "sim/...", value = "@/1023"}   # @ is the input's value
    # on_press, on_release, on_hold (Button, MUX), on_left, on_right (Encoder):
    # {dataref, value} | {command} | {variable, value}  ($ is the current value)
    # hold_delay, repeat_delay (ms) for on_hold; preconditions as below

    [[outputs]]
    name = "Indicator"
    device = "FLAG"                 # none: a helper for references/preconditions
    dataref = "sim/..."             # or variable = "NAME"
    transform = "$*2"               # and/or interpolation = [[x, y], ...],
    # modifiers = [{padding = {length = 4}}, {transform = ...}] in order
    # Stepper: input_rev, output_rev (default: steps = value), compass = true
    # Servo: min = 0, max = 180 (the value is the angle)
    # LedModule: module (1..), digits (the MAX7219's DIG lines, DIG0 the
    #   leftmost shown), points (DIG lines with the decimal point); pad
    #   with a padding modifier, blank with spaces (a precondition only
    #   stops updating: the project format cannot blank on false)
    # ShiftRegister: output = 0.. (Q0 of the first chip is 0, of the second 8)
    # refs = [{output = "Heading", placeholder = "#"}]
    # preconditions = [{output = "Power", op = "=", value = "1"}]
    #   (or {variable = "X", ...}); several are and-ed
    # test = 1                      # the Connector's test value

Only the standard library.
"""

import json
import re
import sys
import tomllib
import uuid
from pathlib import Path
from xml.sax.saxutils import quoteattr

ROOT = Path(__file__).resolve().parent.parent
NS = uuid.UUID("6f1c3a52-1720-4c17-9a72-c172c172c172")   # GUIDs stay the same between runs

# The Nano (Boards/arduino_nano.board.json): pin numbers, A6/A7 analog only
PINS = {f"D{i}": i for i in range(2, 14)} | {f"A{i}": 14 + i for i in range(8)}
ANALOG_ONLY = {"A6", "A7"}
LIMITS = {"Button": 18, "Encoder": 9, "Output": 18, "LedModule": 6, "Servo": 8,
          "Stepper": 4, "AnalogInput": 8, "ShiftRegister": 6, "InputMultiplexer": 6}
EEPROM = 286
MODULE_TYPE = "MobiFlight Nano"
RESERVED = set(".:;,#/|")
STEPS = 2038          # a 28BYJ-48 turn in full steps (63.68:1 gearbox)
FULL_STEP_PROFILE = 0  # the Connector's "28BYJ - Full-step mode (classic)"


class SpecError(Exception):
    pass


def guid(*parts):
    return str(uuid.uuid5(NS, "/".join(parts)))


def subst(value, unit):
    """Replaces {key} by the unit's values in every string of a spec."""
    if isinstance(value, str):
        for k, v in unit.items():
            value = value.replace("{" + k + "}", str(v))
        return value
    if isinstance(value, list):
        return [subst(v, unit) for v in value]
    if isinstance(value, dict):
        return {k: subst(v, unit) for k, v in value.items()}
    return value


def pin(name, where, used, analog=False, input_=False):
    if name not in PINS:
        raise SpecError(f"{where}: no pin {name} on the Nano")
    if name in ANALOG_ONLY and not analog:
        raise SpecError(f"{where}: {name} is analog only")
    if analog and not name.startswith("A"):
        raise SpecError(f"{where}: {name} is not an analog pin")
    if input_ and name == "D13":
        raise SpecError(f"{where}: D13's LED pulls an input down")
    if name in used:
        raise SpecError(f"{where}: {name} is already {used[name]}")
    used[name] = where
    return str(PINS[name])


def board_devices(board, devices):
    """The board's devices as .mfmc XML elements and their EEPROM strings."""
    used, xml, internal, counts = {}, [], [], {}
    for name, d in devices.items():
        t = d["type"]
        where = f"{board} {name}"
        if len(name) > 16 or RESERVED & set(name):
            raise SpecError(f"{where}: device names are at most 16 characters, none of .:;,#/|")
        if t not in LIMITS:
            raise SpecError(f"{where}: unknown type {t}")
        counts[t] = counts.get(t, 0) + 1
        if counts[t] > LIMITS[t]:
            raise SpecError(f"{board}: more than {LIMITS[t]} {t} on a Nano")
        n = quoteattr(name)
        if t == "Button":
            p = pin(d["pin"], where, used, input_=True)
            xml.append(f'<Button Name={n} Pin="{p}" />')
            internal.append(f"1.{p}.{name}:")
        elif t == "Encoder":
            a, b = (pin(x, where, used, input_=True) for x in d["pins"])
            e = d.get("encoder_type", 0)
            xml.append(f'<Encoder Name={n} PinLeft="{a}" PinRight="{b}" EncoderType="{e}" />')
            internal.append(f"8.{a}.{b}.{e}.{name}:")
        elif t == "AnalogInput":
            p = pin(d["pin"], where, used, analog=True)
            s = d.get("sensitivity", 5)
            xml.append(f'<AnalogInput Name={n} Pin="{p}" Sensitivity="{s}" />')
            internal.append(f"11.{p}.{s}.{name}:")
        elif t == "Stepper":
            ps = [pin(x, where, used) for x in d["pins"]]
            home = pin(d["home"], where, used, input_=True) if "home" in d else "0"
            off = "true" if d.get("deactivate", False) else "false"
            prof = d.get("profile", FULL_STEP_PROFILE)
            mode = d.get("mode", 0)   # 0 full step, 1 half step
            xml.append(f'<Stepper Name={n} Pin1="{ps[0]}" Pin2="{ps[1]}" Pin3="{ps[2]}" Pin4="{ps[3]}" '
                       f'BtnPin="{home}" Mode="{mode}" Backlash="0" Deactivate="{off}" Profile="{prof}" />')
            internal.append(f"15.{'.'.join(ps)}.{home}.{mode}.0.{1 if off == 'true' else 0}.{prof}.{name}:")
        elif t == "Servo":
            p = pin(d["pin"], where, used)
            xml.append(f'<Servo Name={n} DataPin="{p}" />')
            internal.append(f"6.{p}.{name}:")
        elif t == "Output":
            p = pin(d["pin"], where, used)
            xml.append(f'<Output Name={n} Pin="{p}" />')
            internal.append(f"3.{p}.{name}:")
        elif t == "LedModule":
            din, cs, clk = (pin(d[k], where, used) for k in ("din", "cs", "clk"))
            br, m = d.get("brightness", 15), d.get("modules", 1)
            xml.append(f'<LedModule Name={n} ModelType="0" DinPin="{din}" ClsPin="{cs}" ClkPin="{clk}" '
                       f'Brightness="{br}" NumModules="{m}" />')
            internal.append(f"16.0.{din}.{cs}.{clk}.{br}.{m}.{name}:")
        elif t == "ShiftRegister":
            data, clock, latch = (pin(d[k], where, used) for k in ("data", "clock", "latch"))
            m = d.get("modules", 1)
            xml.append(f'<ShiftRegister Name={n} LatchPin="{latch}" ClockPin="{clock}" DataPin="{data}" NumModules="{m}" />')
            internal.append(f"10.{latch}.{clock}.{data}.{m}.{name}:")
        elif t == "InputMultiplexer":
            data = pin(d["data"], where, used, input_=True)
            sel = [pin(x, where, used) for x in d["select"]]
            xml.append(f'<InputMultiplexer Name={n} DataPin="{data}" NumBytes="2">\n'
                       f'    <Selector Name="MultiplexerDriver" PinSx="{" ".join(sel)}" />\n'
                       f'  </InputMultiplexer>')
            internal.append(f"14.{data}.{'.'.join(sel)}.2.{name}:")
    size = len("".join(internal))
    if size > EEPROM:
        raise SpecError(f"{board}: the config takes {size} of the Nano's {EEPROM} EEPROM characters, shorten the names")
    return xml, size


def mfmc(board, xml):
    items = "\n".join("  " + x for x in xml)
    return (f'<?xml version="1.0" encoding="utf-8"?>\n'
            f'<Config xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema">\n'
            f'  <ModuleType>{MODULE_TYPE}</ModuleType>\n'
            f'  <ModuleName>{board}</ModuleName>\n'
            f'  <PowerSavingTime>600</PowerSavingTime>\n'
            f'{items}\n</Config>\n')


def variable(name, value="$"):
    return {"TYPE": "number", "Name": name, "Number": 0.0, "Text": "", "Expression": str(value)}


def action(a, where):
    if a is None:
        return None
    if "command" in a:
        return {"Type": "XplaneInputAction", "InputType": "Command", "Path": a["command"], "Expression": "$"}
    if "dataref" in a:
        return {"Type": "XplaneInputAction", "InputType": "DataRef", "Path": a["dataref"],
                "Expression": str(a.get("value", "@"))}
    if "variable" in a:
        return {"Type": "VariableInputAction", "Variable": variable(a["variable"], a.get("value", "@"))}
    raise SpecError(f"{where}: an action is a command, a dataref or a variable")


def preconditions(spec, outputs_by_name, where):
    result = []
    for p in spec.get("preconditions", []):
        if "output" in p:
            if p["output"] not in outputs_by_name:
                raise SpecError(f"{where}: precondition on unknown output {p['output']}")
            t, ref = "config", outputs_by_name[p["output"]]
        else:
            t, ref = "variable", p["variable"]
        result.append({"Type": t, "Ref": ref, "Serial": None, "Pin": None, "Operand": p.get("op", "="),
                       "Value": str(p["value"]), "Logic": p.get("logic", "and"), "Active": True})
    return result


def num(x):
    return format(float(x), "g")


def modifiers(o):
    mods = list(o.get("modifiers", []))
    if "interpolation" in o:
        mods.append({"interpolation": o["interpolation"]})
    if "transform" in o:
        mods.append({"transform": o["transform"]})
    items = []
    for m in mods:
        if "transform" in m:
            items.append({"Type": "Transformation", "Active": True, "Expression": m["transform"]})
        elif "interpolation" in m:
            items.append({"Type": "Interpolation", "Active": True,
                          "Values": {num(x): float(y) for x, y in sorted(m["interpolation"])}})
        elif "padding" in m:
            p = m["padding"]
            items.append({"Type": "Padding", "Active": True, "Length": p["length"],
                          "Character": p.get("char", "0"), "Direction": p.get("direction", "Left")})
    return {"Items": items}


def controller(board):
    # Bound by name: the Connector binds it to the one Nano of that name
    slug = re.sub(r"[^a-z0-9]+", "", board.lower())[:8]
    return {"Name": board, "Serial": f"SN-{slug}"}


def input_items(board, spec, devices, outputs_by_name):
    items = []
    for i in spec.get("inputs", []):
        where = f"{board} input {i['name']}"
        dname = i["device"]
        if dname not in devices:
            raise SpecError(f"{where}: no device {dname}")
        t = devices[dname]["type"]
        item = {"GUID": guid(board, "in", i["name"]), "Active": i.get("active", True), "Name": i["name"],
                "Type": "InputConfigItem", "Controller": controller(board),
                "Preconditions": preconditions(i, outputs_by_name, where),
                "Modifiers": {"Items": []}, "ConfigRefs": refs(i, outputs_by_name, where)}
        button = lambda: {"onPress": action(i.get("on_press"), where),
                          "onRelease": action(i.get("on_release"), where),
                          "onLongRelease": None, "onHold": action(i.get("on_hold"), where),
                          "LongReleaseDelay": 350, "HoldDelay": i.get("hold_delay", 350),
                          "RepeatDelay": i.get("repeat_delay", 0)}
        if t == "Button":
            item |= {"button": button(), "Device": {"Type": "Button", "Name": dname},
                     "DeviceType": "Button", "DeviceName": dname}
        elif t == "InputMultiplexer":
            ch = i["channel"]
            if not 0 <= ch < 16:
                raise SpecError(f"{where}: a channel is 0..15")
            item |= {"inputMultiplexer": {"DataPin": ch} | button(),
                     "DeviceType": "InputMultiplexer", "DeviceName": dname}
        elif t == "Encoder":
            item |= {"encoder": {"onLeft": action(i.get("on_left"), where), "onLeftFast": None,
                                 "onRight": action(i.get("on_right"), where), "onRightFast": None},
                     "Device": {"Type": "Encoder", "Name": dname}, "DeviceType": "Encoder", "DeviceName": dname}
        elif t == "AnalogInput":
            item |= {"analog": {"onChange": action(i.get("on_change"), where)},
                     "Device": {"Type": "AnalogInput", "Name": dname}, "DeviceType": "AnalogInput",
                     "DeviceName": dname}
        else:
            raise SpecError(f"{where}: {dname} is an output")
        items.append(item)
    return items


def refs(spec, outputs_by_name, where):
    result = []
    for r in spec.get("refs", []):
        if r["output"] not in outputs_by_name:
            raise SpecError(f"{where}: reference to unknown output {r['output']}")
        result.append({"Active": True, "Ref": outputs_by_name[r["output"]],
                       "Placeholder": r.get("placeholder", "#"), "TestValue": str(r.get("test", 1))})
    return result


def output_device(o, devices, where):
    dname = o["device"]
    if dname not in devices:
        raise SpecError(f"{where}: no device {dname}")
    d = devices[dname]
    t = d["type"]
    if t == "Stepper":
        rev = o.get("output_rev", STEPS)
        return {"Address": dname, "InputRev": o.get("input_rev", rev), "TestValue": o.get("test_steps", 500),
                "OutputRev": rev, "CompassMode": o.get("compass", False), "Acceleration": 0, "Speed": 0,
                "Type": "Stepper"}
    if t == "Servo":
        return {"Address": dname, "Min": str(o.get("min", 0)), "Max": str(o.get("max", 180)),
                "MaxRotationPercent": "100", "Type": "Servo"}
    if t == "Output":
        return {"Name": dname, "Pin": dname, "Brightness": 255, "PwmMode": False, "Type": "Output"}
    if t == "ShiftRegister":
        if not 0 <= o["output"] < 8 * d.get("modules", 1):
            raise SpecError(f"{where}: {dname} has no output {o['output']}")
        return {"Address": dname, "Pin": f"Output {o['output']}", "Brightness": 255, "PWM": False,
                "Type": "ShiftRegister"}
    if t == "LedModule":
        if not 1 <= o["module"] <= d.get("modules", 1):
            raise SpecError(f"{where}: {dname} has no module {o['module']}")
        # The firmware writes the value's first character to the highest
        # DIG line of the mask; these boards show DIG0 leftmost, so the
        # digits are mirrored and the Connector reverses them back.
        return {"DisplayLedAddress": dname, "DisplayLedConnector": o["module"], "DisplayLedModuleSize": 8,
                "DisplayLedPadding": False, "DisplayLedPaddingChar": "0",
                "DisplayLedDigits": [str(7 - g) for g in o["digits"]],
                "DisplayLedDecimalPoints": [str(7 - g) for g in o.get("points", [])],
                "DisplayLedReverseDigits": True, "DisplayLedBrightnessReference": "", "Type": "LedModule"}
    raise SpecError(f"{where}: {dname} is an input")


def output_items(board, spec, devices, outputs_by_name):
    items = []
    for o in spec.get("outputs", []):
        where = f"{board} output {o['name']}"
        if "dataref" in o:
            source = {"XplaneDataRef": {"Path": o["dataref"]}, "SourceType": "XPLANE", "Type": "XplaneSource"}
        elif "variable" in o:
            source = {"MobiFlightVariable": variable(o["variable"]), "SourceType": "VARIABLE",
                      "Type": "VariableSource"}
        else:
            raise SpecError(f"{where}: a dataref or a variable")
        item = {"Source": source, "TestValue": {"type": 1, "Float64": float(o.get("test", 1)), "String": None}}
        if "device" in o:
            dev = output_device(o, devices, where)
            dname = o["device"]
            item |= {"Device": dev, "DeviceType": dev["Type"], "DeviceName": dname, "Controller": controller(board)}
        else:
            item |= {"DeviceType": "-", "DeviceName": ""}
        item |= {"GUID": outputs_by_name[o["name"]], "Active": o.get("active", True), "Name": o["name"],
                 "Type": "OutputConfigItem", "Preconditions": preconditions(o, outputs_by_name, where),
                 "Modifiers": modifiers(o), "ConfigRefs": refs(o, outputs_by_name, where)}
        items.append(item)
    return items


def load(path):
    spec = tomllib.loads(path.read_text())
    units = spec.pop("units", None) or [{"board": spec["board"]}]
    result = []
    for unit in units:
        s = subst(spec, unit)
        s["board"] = unit["board"]
        result.append(s)
    return result


def main():
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "mobiflight" / "target"
    specs = sorted(ROOT.glob("*/*.mobiflight.toml"))
    config_files, boards, errors = [], set(), []
    for path in specs:
        for spec in load(path):
            board = spec["board"]
            try:
                if board in boards:
                    raise SpecError(f"{path}: board {board} twice")
                boards.add(board)
                devices = spec.get("devices", {})
                xml, size = board_devices(board, devices)
                names = [o["name"] for o in spec.get("outputs", [])]
                if len(set(names)) != len(names):
                    raise SpecError(f"{board}: two outputs of the same name")
                outputs_by_name = {n: guid(board, "out", n) for n in names}
                items = output_items(board, spec, devices, outputs_by_name) + \
                    input_items(board, spec, devices, outputs_by_name)
            except (SpecError, KeyError) as e:
                errors.append(f"{path.relative_to(ROOT)}: {e}")
                continue
            out.mkdir(parents=True, exist_ok=True)
            (out / f"{board}.mfmc").write_text(mfmc(board, xml))
            config_files.append({"Label": board, "FileName": None, "ReferenceOnly": False, "EmbedContent": True,
                                 "ConfigItems": items})
            print(f"{board:14} {len(devices):2} devices, EEPROM {size:3}/{EEPROM}, "
                  f"{len(spec.get('inputs', []))} inputs, {len(spec.get('outputs', []))} outputs")
    if errors:
        sys.exit("\n".join(errors))
    project = {"Name": "Cessna 172N home cockpit", "Sim": "xplane", "Aircraft": [],
               "Features": {"FSUIPC": False, "ProSim": False}, "ConfigFiles": config_files, "_version": "0.9"}
    (out / "cessna172.mfproj").write_text(json.dumps(project, indent=2) + "\n")
    print(f"{out / 'cessna172.mfproj'}: {len(config_files)} boards")


if __name__ == "__main__":
    main()
