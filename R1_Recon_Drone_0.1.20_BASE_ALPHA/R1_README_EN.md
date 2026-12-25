# R1 Recon Drone — 0.1.20 ALPHA

Remote reconnaissance and small-cargo transport for S.T.A.L.K.E.R. Anomaly 1.5.3 + Modded Exes.

## Editions and requirements

- **BASE — DX8 / DX9 / DX10 / DX11 (DX8+).** Normal camera image, no thermal modules, glasses or shader replacements. The user confirmed startup and flight on DX8 MT; this does not certify every EXE or feature on every renderer.
- **EXTENDED — DX11.** Adds camera effects, two thermal modules and tactical glasses with moving wave highlights on enemies visible to the drone.
- Install Modded Exes separately, with custom camera and attachment support. Vanilla executables are not the target. Check the Modded Exes version at the start of the game log; missing required functions produce an addon compatibility message.
- MCM is recommended for bindings and sound toggles; defaults work without it. Neither MCM nor Modded Exes is bundled.
- Enable **one edition only**. The addon includes no DLL and does not patch executables.

## Features

- Three platforms: Light, Advanced and Cargo; interchangeable batteries, cameras, propellers and firmware.
- Manual flight, hover, waypoint routes, return home, follow and circular patrol with suitable firmware.
- Categorized F8 menu, battery/signal/speed/cargo instruments.
- G grip for small items. The artifact module allows overloaded artifact transport; weight affects battery demand and acceleration.
- Artifact search within 100 m and hidden-artifact reveal within 32 m. Circular receiver with pulsing bearing, center distance and detector beeps. Only artifacts online in the engine are detected.
- Timed faction identification up to 100 m in dry weather, shorter in rain and limited by the camera.
- Two-battery solar charger; low-charge return and empty-battery descent.
- Spatial recovery beep every 2 seconds after landing/crash until pickup, with MCM toggle. Offline and other-level drones cannot emit audio.

## Buying and starting

**Sidorovich stocks 1 Light drone, 1 controller, 3 standard batteries and 1 standard propeller set.** The drone is included in his initial supplies and inherited higher tiers. Wait for a stock refresh in an existing save.

New platforms include a basic camera and standard propellers, but **no firmware or battery**. Buy a drone, controller and battery, press F8 with the controller in your backpack, install the battery and launch. Change modules after landing. Your body remains in place and vulnerable.

| Platform | Default radio range | Nominal payload |
|---|---:|---:|
| Light | 180 m | 0.7 kg |
| Advanced | 360 m | 2 kg |
| Cargo | 500 m | 12 kg |

Flea Market traders also stock the Light drone; their newly supplied batteries start at 50% charge. Sakharov stocks the artifact scanner, 3 standard and 2 large batteries. Other equipment is sold by Owl, the military trader and Nimble. Stock depends on edition/restocks; prices depend on trader and economy.

## Controls

F8 menu; WASD movement; R/F ascend/descend; mouse and Q/E camera; wheel zoom; G grip/release; X disconnect; T/M hover/manual; H return home; B land by operator; V/N waypoint/route; J/P follow/patrol with firmware. EXTENDED: C thermal mode. Disconnecting does not stop the drone's current task.

## Installation, updates and removal

1. Back up your save. Land the drone and close the game before updating.
2. Install the selected full ZIP as a separate MO2 mod. Disable the previous edition; replace its folder rather than merging.
3. Restart. The archive has `gamedata` at its root and does not change executables, profiles or saves.

Same-edition updates do not require a new game. EXTENDED → BASE requires a save from before the extended edition was installed, because BASE lacks its items. Full cross-edition save migration is not supplied. To uninstall, disable the addon and load a pre-install save; existing addon items require their configs.

## Conflicts

- Both editions replace the same files → mixing creates inconsistent scripts/items → enable only one.
- Camera/input mods → flight controls may be intercepted → resolve key overlap and disable the competing camera mode before retesting.
- EXTENDED replaces `heatvision.ps`, `model_env_lq.ps`, `ssfx_glass.ps/vs` → competing replacements may break effects or compilation → use a compatible shader patch. Load order alone does not merge implementations.
- Trade mods → Sidorovich's stock may be overridden → inspect effective supplies and wait for a restock.

## Changes and status

0.1.20 adds the Light drone to Sidorovich in both editions and refreshes RU/EN instructions and script version labels.

**ALPHA:** a user reported drone disappearance on DX8 MT; the log confirms `net_destroy` but does not identify the initiator. Version 0.1.19 added online-flag restoration and diagnostics; the underlying cause is not confirmed fixed. Patrol uses local avoidance rather than full pathfinding. Automatic grenade arming on release is not implemented in this build.

0.1.20 checks: Lua syntax, RU/EN tables, trade supplies/inheritance, offline beacon test and ZIP contents/bytes. No fresh 0.1.20 gameplay run or complete DX/AVX/MT matrix.
