// Rudder pedals: a USB game controller with three axes, on an Arduino Pro
// Micro (ATmega32U4, 5 V, 16 MHz), see README.md.
//
// X axis: rudder (the rocker's rotary pot, A0), Y axis: left toe brake
// (A1), Z axis: right toe brake (A2). Each is 0..1023; X-Plane calibrates
// them (Settings, Joystick: move each to both ends) and takes X as yaw,
// Y and Z as the left and right toe brakes.
//
// Needs the Joystick library by Matthew Heironimus
// (https://github.com/MHeironimus/ArduinoJoystickLibrary, version 2.x; in
// the Arduino IDE: Sketch, Include Library, Add .ZIP Library). Board:
// "Arduino Leonardo" or the SparkFun Pro Micro 5V/16MHz entry.

#include <Joystick.h>

const uint8_t PIN_RUDDER = A0;
const uint8_t PIN_BRAKE_L = A1;
const uint8_t PIN_BRAKE_R = A2;

// Readings averaged per report (the pots' noise; 16 x 10 bit = 14 bit)
const uint8_t SAMPLES = 16;
// Only send when an axis moved by more than this (of 1023), so a pedal at
// rest does not flood the PC with reports
const int DEADBAND = 1;

// One reversed axis is a pot wired the other way round: swap its 5V and
// GND wires, or set its flag here
const bool REVERSE_RUDDER = false;
const bool REVERSE_BRAKE_L = false;
const bool REVERSE_BRAKE_R = false;

Joystick_ joystick(JOYSTICK_DEFAULT_REPORT_ID, JOYSTICK_TYPE_JOYSTICK,
                   0, 0,                   // no buttons, no hat
                   true, true, true,       // X, Y, Z
                   false, false, false,    // no Rx, Ry, Rz
                   false, false,           // no rudder, throttle usage
                   false, false, false);   // no accelerator, brake, steering

int last[3] = {-100, -100, -100};

int readAxis(uint8_t pin, bool reverse) {
  long sum = 0;
  for (uint8_t i = 0; i < SAMPLES; i++) sum += analogRead(pin);
  int v = sum / SAMPLES;
  return reverse ? 1023 - v : v;
}

void setup() {
  joystick.setXAxisRange(0, 1023);
  joystick.setYAxisRange(0, 1023);
  joystick.setZAxisRange(0, 1023);
  joystick.begin(false);                   // send only on sendState()
}

void loop() {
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
    joystick.setXAxis(last[0]);
    joystick.setYAxis(last[1]);
    joystick.setZAxis(last[2]);
    joystick.sendState();
  }
  delay(2);                                // about 250 reports a second at most
}
