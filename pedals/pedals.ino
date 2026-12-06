// Rudder pedals: a Bluetooth (BLE) game controller with three axes, on an
// ESP32 DevKit (ESP32-WROOM-32, the one the throttle quadrant had), see
// README.md.
//
// X axis: rudder (the rocker's rotary pot, GPIO34), Y axis: left toe brake
// (GPIO35), Z axis: right toe brake (GPIO32). Each is 0..32767; X-Plane
// calibrates them (Settings, Joystick: move each to both ends) and takes X
// as yaw, Y and Z as the left and right toe brakes.
//
// The pots run on the ESP32's 3.3 V (never 5 V: its pins take 3.3 V at
// most) and sit on ADC1 pins (ADC2 does not work while the radio is on).
//
// Needs the ESP32 boards in the Arduino IDE (Espressif's "esp32" in the
// Boards Manager; board: "ESP32 Dev Module") and the ESP32-BLE-Gamepad
// library by lemmingDev (https://github.com/lemmingDev/ESP32-BLE-Gamepad,
// version 0.7 or later) with NimBLE-Arduino, both in the Library Manager.
// Pair "C172 Rudder Pedals" in Windows' Bluetooth settings once; it
// reconnects by itself when powered.

#include <BleGamepad.h>

const uint8_t PIN_RUDDER = 34;
const uint8_t PIN_BRAKE_L = 35;
const uint8_t PIN_BRAKE_R = 32;

// Readings averaged per report (the ESP32's ADC is noisy)
const uint8_t SAMPLES = 32;
// Only send when an axis moved by more than this (of 32767), so a pedal at
// rest does not flood the link with reports
const int DEADBAND = 24;

// One reversed axis is a pot wired the other way round: swap its 3V3 and
// GND wires, or set its flag here
const bool REVERSE_RUDDER = false;
const bool REVERSE_BRAKE_L = false;
const bool REVERSE_BRAKE_R = false;

BleGamepad gamepad("C172 Rudder Pedals", "cessna172", 100);

int last[3] = {-1000, -1000, -1000};

// 0..32767 from the pot's wiper; analogReadMilliVolts uses the chip's
// calibration, so the ends come out near 0 and 3.3 V (X-Plane takes the
// rest out in its calibration)
int readAxis(uint8_t pin, bool reverse) {
  long sum = 0;
  for (uint8_t i = 0; i < SAMPLES; i++) sum += analogReadMilliVolts(pin);
  long v = constrain(sum / SAMPLES * 32767L / 3300, 0L, 32767L);
  return reverse ? 32767 - v : v;
}

void setup() {
  analogSetAttenuation(ADC_11db);          // the whole 0..3.3 V
  BleGamepadConfiguration config;
  config.setAutoReport(false);             // send only on sendReport()
  config.setControllerType(CONTROLLER_TYPE_JOYSTICK);
  config.setButtonCount(0);
  config.setHatSwitchCount(0);
  config.setWhichAxes(true, true, true,    // X, Y, Z
                      false, false, false, // no Rx, Ry, Rz
                      false, false);       // no sliders
  config.setAxesMin(0);
  config.setAxesMax(32767);
  gamepad.begin(&config);
}

void loop() {
  if (!gamepad.isConnected()) {
    delay(100);
    return;
  }
  int v[3] = {readAxis(PIN_RUDDER, REVERSE_RUDDER),
              readAxis(PIN_BRAKE_L, REVERSE_BRAKE_L),
              readAxis(PIN_BRAKE_R, REVERSE_BRAKE_R)};
  bool changed = false;
  for (uint8_t i = 0; i < 3; i++)
    if (abs(v[i] - last[i]) > DEADBAND) {
      last[i] = v[i];
      changed = true;
    }
  if (changed) {
    gamepad.setX(last[0]);
    gamepad.setY(last[1]);
    gamepad.setZ(last[2]);
    gamepad.sendReport();
  }
  delay(5);                                // about 100 reports a second at most
}
