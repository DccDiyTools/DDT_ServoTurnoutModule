# CE Certification Status and Disclaimer

> [!IMPORTANT]
> The DDT Servo Turnout Module is **not CE certified**. It has not been tested
> or assessed for conformity with any EU directive or regulation, it has no EU
> Declaration of Conformity, and it must not be presented as CE marked.
>
> A finished product based on this design could probably follow the
> self-declaration route, where the manufacturer assesses conformity without a
> notified body. This has not been done because the testing and documentation
> are too expensive for a personal project.

## Purpose of the project

This is a personal development project, shared as an open-hardware design for
model railway hobbyists. It is not a commercial product.

Anybody is welcome to study it, learn from it, build it, modify it, and share
it under the terms of the project [licenses](#licenses).

## Use at your own responsibility

If you build, modify, or use this module, **you do so under your own
responsibility**. This includes:

- checking that the design is suitable for your application
- assembling, wiring, and testing it correctly
- staying within the [supply voltage limits](README.md#supply-voltage-limits)
- using suitable power supplies, with overcurrent protection
- following the safety rules and laws that apply where you live

The design is provided "as is", without warranty of any kind. To the maximum
extent permitted by law, the author accepts no liability for injury, damage,
or loss arising from the design or from anything built with it.

## No harmful functionality

The module contains no functionality that is intended to cause harm to people,
animals, property, or other equipment. It only does what the
[README](README.md) describes: it drives a small servo, two indicator LEDs, a
relay coil, and a logic-level state output.

- It is designed for low-voltage DC supplies only, 12 V or less. It must never
  be connected to mains voltage.
- It has no radio transmitter.
- It has no microcontroller or firmware, and it does not collect, store, or
  send data.
- The full schematic and PCB design are public, so anybody can check how it
  works.

As with any electronic circuit, wrong wiring, an unsuitable power supply, or a
faulty part can still cause overheating, damage, or unexpected servo movement.
Do not leave the module powered unattended, and do not use it where a failure
could put people or property at risk.

## Reporting a flaw

If you find a flaw in the design or the documentation, especially one that
could affect safety, please report it on the project's GitHub repository:

- open an [issue](https://github.com/DccDiyTools/DDT_ServoTurnoutModule/issues) that describes the problem and how to reproduce it, or
- open a [pull request](https://github.com/DccDiyTools/DDT_ServoTurnoutModule/pulls) if you already have a fix.

Reports help everybody who builds the module. Please check the open issues
before you build or use it, because known flaws may not be fixed yet.

## If you sell or distribute it

Anybody who places a device based on this design on the market is responsible
for its compliance, including any testing, technical documentation, and CE
marking that the law requires. Nothing in this repository can be used as proof
of conformity.

## Licenses

- Hardware: [CERN Open Hardware Licence v2 - Strongly Reciprocal](LICENSE-HARDWARE)
- Other repository contents: [GNU GPL v3](LICENSE)

Both licenses include their own disclaimers of warranty and liability. This
document is a summary for information and does not change the license terms.
