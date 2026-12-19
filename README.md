# DDT Servo Turnout Module

An open-hardware interface for controlling model railway turnouts (also called
**points**) with servo motors.

The module sits between a model railway controller or microcontroller and the
turnout. It takes logic-level control signals from the controller and drives
the servo, the Closed and Thrown indicator LEDs, an optional frog-polarity
relay, and a logic-level state output. Each load has its own power input, so
the servo, relay, LEDs, and logic can run from different supply voltages.

## High-level overview

```text
                              Servo   Relay   LED     Logic
                              power   power   power   power
                                |       |       |       |
                                v       v       v       v
+---------------------+     +------------------------------------+
| Controller / MCU    |     | DDT Servo Turnout Module           |
| Arduino UNO, ESP32, |     |                                    |
| or similar          |     |                                    |
|                     |     |                                    |
|        Servo enable |---->| Servo power switch --+             |
|  Servo signal (PWM) |---->| Servo signal --------+-------------|----> Servo (VCC, signal, GND)
|                     |     |                                    |
|        Closed (PWM) |---->| Closed LED driver -----------------|----> Closed LED
|        Thrown (PWM) |---->| Thrown LED driver -----------------|----> Thrown LED
|               Relay |---->| Relay driver ----------------------|----> Relay coil
|              Status |---->| Status LED, state output ----------|----> State (logic level)
|                     |     |                                    |
+---------------------+     +------------------------------------+
```

## Turnout states

| State | Meaning |
| --- | --- |
| **Closed** | The train follows the normal or straight route. |
| **Thrown** | The train follows the alternate or divergent route. |

The exact meaning of these states depends on the layout. The servo moves
smoothly between the two positions so the turnout can behave like a traditional
slow-moving point motor.

## Features

- Interface for an existing controller or microcontroller
- Servo output with switched servo power, controlled by a servo-enable input
- Closed and Thrown LED outputs for panel indicators, dimmable with PWM
- Relay-driver output for optional frog-polarity switching
- Logic-level state output (0 = Closed, 1 = Thrown) and an on-board status LED
- Separate power inputs for the servo, relay, LEDs, and logic

The relay itself is not included. This lets the builder select a relay that
matches the turnout, frog voltage, and expected electrical load.

## Inputs and outputs

### Power inputs

| Input | Powers |
| --- | --- |
| **Servo power** | The servo motor, switched through to the servo output by the *Servo enable* control input. |
| **Relay power** | The relay coil connected to the *Relay* output. |
| **LED power** | The external Closed and Thrown LEDs. |
| **Logic power** | The module's on-board status LED and the *State* output. |

### Control inputs

| Input | Signal | Function |
| --- | --- | --- |
| **Servo enable** | Digital | Connects servo power to the servo VCC pin. |
| **Servo signal** | PWM | Sets the servo position. |
| **Closed** | Digital or PWM | Turns on the Closed LED. A PWM signal can be used to dim it. |
| **Thrown** | Digital or PWM | Turns on the Thrown LED. A PWM signal can be used to dim it. |
| **Relay** | Digital | Energizes the relay coil. |
| **Status** | Digital | Sets the turnout status reported by the on-board status LED and the *State* output. |

### Outputs

| Output | Pins | Description |
| --- | --- | --- |
| **Servo** | 3 (VCC, signal, GND) | Servo cable. VCC comes from servo power when *Servo enable* is active. |
| **Closed LED** | 2 | Connection for the Closed indicator LED. |
| **Thrown LED** | 2 | Connection for the Thrown indicator LED. |
| **Relay** | 2 | Connected directly to the relay coil. The relay is not included. |
| **State** | 2 | Logic-level turnout state, driven from logic power: `0` = Closed, `1` = Thrown. |

Voltage ranges and current ratings will be documented when the schematic is
finished.

## Project status

The repository contains an initial KiCad project. The schematic and PCB layout
are under development and are not yet ready for manufacturing.

## Repository layout

- `boards/ServoTurnoutModule/` - KiCad schematic and PCB project
- `doc/` - Documentation and supporting images
- `sims/` - Circuit simulations
- `LICENSE` - Software license
- `LICENSE-HARDWARE` - Hardware license

## License

- Hardware: CERN Open Hardware Licence v2 - Strongly Reciprocal
- Other repository contents: GNU GPL v3