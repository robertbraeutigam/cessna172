#!/usr/bin/env python3
"""Checks mobiflight.py against configs made by hand in the Connector.

    python3 mobiflight/test_mobiflight.py

reference.mfproj is a project the Connector saved (schema 0.11), with
Compass and Ignition set up by hand and working in the cockpit. The
generated configs must be the same, except for names (configs, devices,
boards, serials, GUIDs) and what schema 0.9 writes that 0.11 drops or
leaves at its default (DeviceType, DeviceName, empty lists, nulls). The
compass's N offset comes from a local.toml table, as on that cockpit.
"""

import contextlib
import io
import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import mobiflight  # noqa: E402

REFERENCE = Path(__file__).resolve().parent / "reference.mfproj"
LOCAL = {"Compass": {"offset": 14}}
# The reference's boards and devices by their names here
BOARDS = {"Compass": "Compass", "Switch": "Ignition"}
DEVICES = {"Stepper": "CARD", "IgnOff": "OFF", "MagR": "R", "MagL": "L", "MagBoth": "BOTH",
           "IgnStart": "START"}
DROP = {"GUID", "Name", "Controller", "DeviceType", "DeviceName", "SourceType"}


def clean(value):
    """Without the names and the empty or null values."""
    if isinstance(value, dict):
        result = {}
        for k, v in value.items():
            if k in DROP:
                continue
            v = clean(v)
            if v in (None, [], {}, {"Items": []}):
                continue
            result[k] = v
        return result
    if isinstance(value, list):
        return [clean(v) for v in value]
    return value


def normal(item, devices=None):
    item = json.loads(json.dumps(item))
    device = item.get("Device")
    if device:
        for k in ("Name", "Address"):
            if k in device and devices is not None:
                device[k] = devices[device[k]]
        device.pop("Name", None) if "Address" in device else None
    return json.dumps(clean(item), sort_keys=True, indent=1)


def build(local):
    with contextlib.redirect_stdout(io.StringIO()):
        return mobiflight.build(local)


class Reference(unittest.TestCase):
    def setUp(self):
        boards, errors = build(LOCAL)
        self.assertEqual(errors, [])
        self.generated = {f["Label"]: f["ConfigItems"] for _, _, f in boards}
        saved = json.loads(REFERENCE.read_text(encoding="utf-8-sig"))
        self.reference = {}
        for f in saved["ConfigFiles"]:
            for item in f["ConfigItems"]:
                self.reference.setdefault(BOARDS[item["Controller"]["Name"]], []).append(item)

    def test_same_configs(self):
        for board, items in self.reference.items():
            with self.subTest(board=board):
                want = sorted(normal(i, DEVICES) for i in items)
                got = sorted(normal(i) for i in self.generated[board])
                self.assertEqual(got, want)

    def test_only_built_boards(self):
        self.assertEqual(sorted(self.generated), ["Compass", "Ignition"])

    def test_serial_and_name(self):
        boards, _ = build({"Ignition": {"serial": "SN-118-F46", "name": "Switch"}})
        name, _, f = next(b for b in boards if b[2]["Label"] == "Ignition")
        self.assertEqual(name, "Switch")
        for item in f["ConfigItems"]:
            self.assertEqual(item["Controller"], {"Name": "Switch", "Serial": "SN-118-F46"})

    def test_enable(self):
        boards, _ = build({"Ignition": {"enabled": False}, "Flaps": {"enabled": True}})
        self.assertEqual(sorted(b[2]["Label"] for b in boards), ["Compass", "Flaps"])

    def test_unknown(self):
        _, errors = build({"Compass": {"offst": 1}, "Nope": {}})
        self.assertEqual(len(errors), 2)


if __name__ == "__main__":
    unittest.main()
