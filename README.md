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

#### Supply voltage limits

| Supply | Nominal | Allowed range | Notes |
| --- | --- | --- | --- |
| **Servo** | 5 V | 4.8–8.4 V | Micro servos such as the SG90 or GS-1502 are rated 4.8–6 V. The upper limit leaves room for 7.4 V high-voltage servos. |
| **Relay** | 12 V | 5–12 V | Use a relay with a coil rated for this supply. 5 V and 12 V coils are the most common. The relay driver parts are rated up to 24 V. |
| **LED** | 12 V | 5–12 V DC | Above 5 V, each LED needs a series resistor in its cable. See [LED brightness](#led-brightness). AC accessory supplies are not supported. |
| **Logic** | 3.3 V or 5 V | 3.3–5 V | Must match the logic level of the controller. |

All supplies share a common GND with the controller.

#### Sharing a supply

Each supply rail has a 3-pin header, J11–J14, that is not fitted. All three
pins of a header are connected to that rail. To feed two rails from one
screw terminal, solder a wire between their headers. With three pins per
header, one rail can be linked to up to two others.

| Header | Rail |
| --- | --- |
| J11 | Servo (`VSERVO`) |
| J12 | Relay (`VRELAY`) |
| J13 | LED (`VLED`) |
| J14 | Logic (`VLOGIC`) |

Common combinations:

- **12 V system:** link J12 and J13 so the relay and the LEDs share the 12 V
  supply. The servo still needs its own 5 V supply.
- **5 V system:** link J11 and J13, and J12 if the relay has a 5 V coil. Link
  J14 as well only if the controller uses 5 V logic.

> [!WARNING]
> Before linking two rails, check that the voltage is within the
> [limits](#supply-voltage-limits) of every rail on the link. Never link the
> logic rail to a supply above 5 V, and never link the servo rail to a supply
> above 8.4 V. Use only one screw terminal per linked group, so that two
> supplies are never connected together.

> [!IMPORTANT]
> If the servo rail is part of a linked group, solder the screw terminal at
> **J1 (`VSERVO`)** and leave the terminals of the other linked rails unfitted.
> Only the servo rail has tracks sized for the servo current. The relay, LED,
> and logic tracks are narrower.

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

### LED brightness

The module has a 150 Ω resistor in series with each LED output (R9 and R12).
This value gives a bright LED with a 5 V LED supply:

| LED color | Typical forward voltage | Current at 5 V |
| --- | --- | --- |
| Red | 2.0 V | about 20 mA |
| Yellow or green | 2.2 V | about 19 mA |
| White or blue | 3.0 V | about 13 mA |

To dim an LED, or to use an LED supply above 5 V, add a resistor in series
with the LED in its cable, as with other accessory modules. Calculate it with:

```text
R_cable = (V_LED - V_F) / I_LED - 150 Ω
```

For example, a red LED at 10 mA from a 12 V supply needs
(12 V - 2 V) / 0.01 A - 150 Ω = 850 Ω, so use the nearest standard value,
820 Ω or 1 kΩ.

> **Warning:** Do not connect an LED without a cable resistor to an LED supply
> above 5 V. At 12 V, a red LED would draw about 67 mA and the 150 Ω resistor
> would dissipate about 0.7 W. Both would fail.

Current ratings will be documented when the schematic is finished.

## Assembly

The board is designed for SMD assembly by JLCPCB. Every SMD part has an `LCSC`
field with its LCSC part number, and all of them are JLCPCB Basic parts, so
there are no extended-part loading fees.

The builder solders the through-hole parts by hand:

| Part | Description | Order code |
| --- | --- | --- |
| C1 | 100 µF 16 V radial electrolytic, 5 mm diameter, 2 mm lead pitch (Panasonic EEUFR1C101) | Farnell 2760325 |
| J1–J4 | 2-way 3.5 mm screw terminal, 26–16 AWG (Phoenix Contact PT 1,5/2-3,5-H, 1984617) | Farnell 2776442 |
| J5–J10 | 2.54 mm pin headers | – |
| J11–J14 | Not fitted. Solder a wire here to share a supply, see [Sharing a supply](#sharing-a-supply) | – |

### Screw terminal alternatives

The footprint is `TerminalBlock_Phoenix_PT-1,5-2-3.5-H_1x02_P3.50mm_Horizontal`:
two pins on a 3.5 mm pitch with 1.2 mm holes. Most 2-way 3.5 mm screw
terminals with a single row of pins fit it. The body depth and the position of
the wire entry can differ slightly between brands, so check the datasheet
before you order. Push-in spring terminals, 45° terminals and pluggable
terminals use different footprints and do not fit.

These LCSC parts are 2-way 3.5 mm screw terminals. None of them is a JLCPCB
Basic part, so it is cheaper to solder them by hand than to have them
assembled. Prices are for 100 pieces in December 2026.

| LCSC | Part | Wire | Price |
| --- | --- | --- | --- |
| C466970 | DORABO DB125-3.5-2P-GN-S | 28–16 AWG, 1.0 mm² | $0.15 |
| C474930 | Cixi Kefa KF128L-3.5-2P | 26–16 AWG, 1.0 mm² | $0.12 |
| C784940 | Ningbo Xinlaiya XY302V-3.5-2P | 26–16 AWG, 1.0 mm² | $0.12 |
| C723982 | DEGSON DG381S-3.5-02P-14-00A(H) | 26–16 AWG, 1.5 mm² | $0.29 |
| C695629 | DORABO DB301V-3.5-2P-GN-S | 24–18 AWG, 1.0 mm² | $0.09 |
| C474892 | Cixi Kefa KF350-3.5-2P | 24–18 AWG, 0.75 mm² | $0.10 |
| C89122 | Phoenix Contact MKDS 1/2-3,5 (1751248) | 30–16 AWG, 1.5 mm² | $0.60 |

The DB301V and KF350 are the cheapest, but they are only rated for 24–18 AWG.
Thinner wire is common on model railway layouts, so prefer one of the others.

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