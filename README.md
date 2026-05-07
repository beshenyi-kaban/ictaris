# ictaris

Ground-vehicle (MBT/IFV) fire-control computer library, Ada 2012. Implements the
ballistic solution and engagement sequencing for a stabilized main-gun mount:
ammunition library, ballistic trajectory & superelevation, lead-angle
prediction, laser-range-finder return processing, muzzle-reference compensation,
two-axis gun stabilisation, hit-probability estimation, FCS state machine, and
MIL-STD-1553 / CAN message framing. The tone targets a mature embedded codebase
running on a hardened single-board computer (PowerPC e500 / LEON3 class).

## Package layout

| Package                      | Responsibility                                         |
| ---------------------------- | ------------------------------------------------------ |
| `Ictaris.Types`              | Common scalar types, angles, ranges, velocities        |
| `Ictaris.Units`              | Unit conversions (mils, NATO mils, deg, rad, m/s, kts) |
| `Ictaris.Ammo`               | Ammunition library: APFSDS / HEAT-MP / HE-OR-T entries |
| `Ictaris.Met`                | Meteorological correction (ICAO ISA, wind, density)    |
| `Ictaris.Ballistics`         | Drag-table integration, time-of-flight, drop, drift    |
| `Ictaris.Lead`               | Moving-target lead angle (own-motion compensated)      |
| `Ictaris.Superelevation`     | Superelevation incl. cant & Coriolis correction        |
| `Ictaris.Lrf`                | LRF multi-return discrimination & range gating         |
| `Ictaris.Mrs`                | Muzzle Reference System – gun-droop / boresight delta  |
| `Ictaris.Stab`               | Two-axis gun stabilisation, rate-gyro PI loop          |
| `Ictaris.Hit_Prob`           | First-round hit probability (bivariate Gaussian)       |
| `Ictaris.Fcs`                | Engagement state machine (SAFE→READY→LASE→COMPUTE→FIRE)|
| `Ictaris.Audit`              | Event ring buffer, monotonic engagement log            |
| `Ictaris.Bus`                | CAN 2.0B / 1553B framing, CRC, scheduling              |

## Build

A GNAT project file `ictaris.gpr` is provided. Tested under GNAT CE 2021 with
`-gnat2012 -gnatwa -gnatVa -O2`. The library is pure-Ada and has no runtime
dependencies beyond `Ada.Real_Time`.

```
gprbuild -P ictaris.gpr
gprbuild -P ictaris.gpr tests/tests.adb
```

## Status

Internal qualification has covered nominal engagement profiles; sustained-fire
and degraded-sensor regimes are still under test. Not certified to any specific
ASIL/SIL level – integrators are responsible for system-level safety case.
