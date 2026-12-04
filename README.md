# Cessna 172 home cockpit

A home cockpit of the Cessna 172N for the X-Plane flight simulator: 3D printed parts designed in [OpenSCAD](https://openscad.org/), around cheap off-the-shelf switches, potentiometers, steppers and servos. Most components run [MobiFlight](https://www.mobiflight.com/) on an Arduino Nano of their own (a few simple ones share one), and the force feedback yoke runs on a [VPforce](https://docs.vpforce.eu/products/diy-kits/) controller. Three of its 22 components are built so far.

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_hero_dark.png"><img alt="The complete cockpit: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/frame/frame_hero.png"></picture></a>

**[Explore the cockpit in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame)** · [Building](docs/building.md) · [Electrics and MobiFlight](docs/electrics.md)

## Components

### Structure

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="frame/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_thumb_dark.png"><img alt="Cockpit frame" width="180" src="https://robertbraeutigam.github.io/cessna172/frame/frame_thumb.png"></picture></a><br><b><a href="frame/README.md">Cockpit frame</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Flight controls

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="yoke/yoke.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/yoke_thumb_dark.png"><img alt="Control wheel" width="180" src="https://robertbraeutigam.github.io/cessna172/yoke/yoke_thumb.png"></picture></a><br><b><a href="yoke/yoke.md">Control wheel</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="yoke/ffb.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_thumb_dark.png"><img alt="Force feedback base" width="180" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_thumb.png"></picture></a><br><b><a href="yoke/ffb.md">Force feedback base</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Instruments

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="compass/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/compass/compass_thumb_dark.png"><img alt="Compass" width="180" src="https://robertbraeutigam.github.io/cessna172/compass/compass_thumb.png"></picture></a><br><b><a href="compass/README.md">Compass</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/built-dark.svg"><img alt="Built" src="https://robertbraeutigam.github.io/cessna172/status/built.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/asi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_thumb_dark.png"><img alt="Airspeed indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_thumb.png"></picture></a><br><b><a href="instruments/asi.md">Airspeed indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/ai.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/ai_thumb_dark.png"><img alt="Attitude indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/ai_thumb.png"></picture></a><br><b><a href="instruments/ai.md">Attitude indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/alt.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_thumb_dark.png"><img alt="Altimeter" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_thumb.png"></picture></a><br><b><a href="instruments/alt.md">Altimeter</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
<tr></tr><tr>
<td align="center" width="25%"><a href="instruments/tc.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_thumb_dark.png"><img alt="Turn coordinator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_thumb.png"></picture></a><br><b><a href="instruments/tc.md">Turn coordinator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/hi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/hi_thumb_dark.png"><img alt="Heading indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/hi_thumb.png"></picture></a><br><b><a href="instruments/hi.md">Heading indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/vsi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_thumb_dark.png"><img alt="Vertical speed indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_thumb.png"></picture></a><br><b><a href="instruments/vsi.md">Vertical speed indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/rpm.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/rpm_thumb_dark.png"><img alt="RPM indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/rpm_thumb.png"></picture></a><br><b><a href="instruments/rpm.md">RPM indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
<tr></tr><tr>
<td align="center" width="25%"><a href="instruments/cdi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/cdi_thumb_dark.png"><img alt="NAV indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/cdi_thumb.png"></picture></a><br><b><a href="instruments/cdi.md">NAV indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Radios

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="radio/kma26.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_thumb_dark.png"><img alt="KMA 26 audio panel" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_thumb.png"></picture></a><br><b><a href="radio/kma26.md">KMA 26 audio panel</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="radio/kx155.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kx155_thumb_dark.png"><img alt="KX155 NAV/COM" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kx155_thumb.png"></picture></a><br><b><a href="radio/kx155.md">KX155 NAV/COM</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="radio/kt76c.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_thumb_dark.png"><img alt="KT 76C transponder" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_thumb.png"></picture></a><br><b><a href="radio/kt76c.md">KT 76C transponder</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Lower panel

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="ignition/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_thumb_dark.png"><img alt="Ignition" width="180" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_thumb.png"></picture></a><br><b><a href="ignition/README.md">Ignition</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/built-dark.svg"><img alt="Built" src="https://robertbraeutigam.github.io/cessna172/status/built.svg"></picture></td>
<td align="center" width="25%"><a href="switchpanel/switches.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_thumb_dark.png"><img alt="Switches" width="180" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_thumb.png"></picture></a><br><b><a href="switchpanel/switches.md">Switches</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="switchpanel/primer.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_thumb_dark.png"><img alt="Primer" width="180" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_thumb.png"></picture></a><br><b><a href="switchpanel/primer.md">Primer</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="parkbrake/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_thumb_dark.png"><img alt="Parking brake" width="180" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_thumb.png"></picture></a><br><b><a href="parkbrake/README.md">Parking brake</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Engine and trim

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="throttle/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/throttle/throttle_box_thumb_dark.png"><img alt="Throttle quadrant" width="180" src="https://robertbraeutigam.github.io/cessna172/throttle/throttle_box_thumb.png"></picture></a><br><b><a href="throttle/README.md">Throttle quadrant</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/older-dark.svg"><img alt="Built (older version)" src="https://robertbraeutigam.github.io/cessna172/status/older.svg"></picture></td>
<td align="center" width="25%"><a href="flaps/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/flaps/flaps_thumb_dark.png"><img alt="Flaps panel" width="180" src="https://robertbraeutigam.github.io/cessna172/flaps/flaps_thumb.png"></picture></a><br><b><a href="flaps/README.md">Flaps panel</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="pedestal/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_thumb_dark.png"><img alt="Pedestal" width="180" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_thumb.png"></picture></a><br><b><a href="pedestal/README.md">Pedestal</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>
