# Mini rack

A 10-inch, 3D-printed server rack for a six-drive NAS, a mini PC, a network switch and one 12 V power supply. The frame is built from [HomeRacker](https://github.com/kellerlabs/homeracker) bars, connectors and lock pins.

![The rack with its lights on](images/front-lights.jpg)

| Version | What it is |
|---|---|
| [v1](https://github.com/askcloudarchitech/mini-rack/tree/v1) | TL-SG108 switch, access point tied to the back, original power panel |
| [v2](https://github.com/askcloudarchitech/mini-rack/tree/v2) | PoE switch, access point inside, redesigned power panel. In progress |

**You are looking at v2.** v2 is the planned upgrade. It adds a PoE switch, moves the access point inside, and has a new power panel. **It isn't finished:** the PoE switch has no mount yet, so use the 1U blank panel over that slot.

## Safety

**This rack contains mains wiring. A mistake can kill someone or start a fire.** Have someone qualified do the wiring or check it before you plug it in. Unplug the rack at the wall before you open or reach into it. Put a fuse on every 12 V wire. Use this design at your own risk.

> The v2 power panel adds a covered inlet, a covered mains channel, a cord clamp and a fuse block shelf. These are meant to reduce the risk, but they have not been tested or certified. Print the panel and its covers in a UL94 V-0 filament.

## Print it

Three Bambu Studio projects, laid out for a Bambu Lab H2D (the largest covers are 315 x 295 mm):

1. [`1-homeracker-parts.3mf`](print/1-homeracker-parts.3mf): bars, connectors, feet, lock pins, rack adapters
2. [`2-custom-homeracker-parts.3mf`](print/2-custom-homeracker-parts.3mf): LED clips, covers, handles
3. [`3-server-u-parts.3mf`](print/3-server-u-parts.3mf): trays, panels, fan plates and the drive exhaust

Single parts are in [`print/stl`](print/stl). The files have not been test-sliced, and not every part has been printed yet, so check the fit with one piece before you print a full plate. The two top depth bars carry the handles: print them solid.

- [Parts list](docs/parts-list.md), with Amazon links for the bought hardware (paid affiliate links)
- [Build steps](docs/build-steps.md)

## What was designed for this rack

| Part | What it does |
|---|---|
| LED strip clip | Snaps into any free HomeRacker lock-pin hole and holds an 8 mm LED strip |
| Trimmed 2U top end cover | A HomeRacker end cover with 1.5 mm off its underside, to clear a tall 1U mount |
| Top, bottom and side covers | Pin onto the bars, with vents beside the electronics |
| Handles | Sit over the top depth bars |
| Mini-ITX tray, 2U | Motherboard tray with a front I/O cutout |
| USB hub mount, 1U | Holds an Ejay USB hub at the front |
| Barrel jack keystone | Puts a 5.5 x 2.1 mm panel jack (10.75 mm thread) in a keystone port. A separate lock clip behind it takes the push when you plug in |
| Keystone blank | Fills an unused keystone port and clicks in from behind |
| Drive tray fronts | A front plate and pull handle for each drive, with no latch or springs. They screw onto the sleds from [Sin's caddy](https://makerworld.com/en/models/1165457-3-5-inch-server-hard-drive-caddy-huawei-compatible) and replace its original front, because the right springs for that were hard to find |
| Drive exhaust | Collar, cable well, lid, hood and 3U plate that duct a 120 mm fan to the drive bay |
| Case fan plate, 3U | Holds a Noctua NF-A9x14 |
| Power panel, 1U back | Fused inlet, three keystone ports and a tray for the supply |
| Access point panel, 1U back | Puts a UniFi AC Mesh inside the rack, with its antennas outside |

![The back](images/back.jpg)

## Edit it

- `design/project` holds the 3D model as text files, for Claude's 3D Builds. Downloaded parts are left out, so there are gaps where they go.
- `src/power_panel.scad` is the power panel in OpenSCAD.
- `src/usb-hub-mount.step` is the USB hub mount.
- `src/drive_tray_front.py` makes the drive tray fronts and handles.

The rack measures 345 mm from front rail to back rail.

## Credits and downloaded parts

These parts are used in the rack but are not in this repository. Get them from their designers.

| Part | Designer | Where |
|---|---|---|
| Switch mount: TP-Link 8 Port Switch (TL-SG108) 10 in Rack Mount | FadyFaheem | [MakerWorld](https://makerworld.com/en/models/1765496-tp-link-8-port-switch-tl-sg108-10-in-rack-mount) |
| Patch panel and labels: Customizable 10" Keystone Panel, 12 ports | See its page | [MakerWorld](https://makerworld.com/en/models/2964908) |
| Mini PC mount: made with 10in Server Rack Mount Generator | StanDaMan | [MakerWorld](https://makerworld.com/en/models/3331930) |
| Drive bay and its SATA bars: 10" Rack 2U 6-Bay 3.5" HDD Bay - Huawei V3 Trays (CC BY-NC-ND 4.0) | Texion | [MakerWorld](https://makerworld.com/en/models/3283954-10-rack-2u-6-bay-3-5-hdd-bay-huawei-v3-trays) |
| Drive sleds: 3.5-inch Server Hard Drive Caddy (Huawei Compatible). Only the sled is used, not its front (Standard Digital File License) | Sin | [MakerWorld](https://makerworld.com/en/models/1165457-3-5-inch-server-hard-drive-caddy-huawei-compatible) |

HomeRacker is by [KellerLab](https://makerworld.com/en/@kellerlab), and its models are licensed under CC BY-SA 4.0. The bars, connectors, feet, lock pins, adapters and end covers here were generated from its files. The covers, handles and LED clips were made to fit them. HomeRacker is an unregistered trademark of Patrick Poetz. This project is not affiliated with it.

The custom parts were designed with help from Claude.

## License

[Creative Commons Attribution-ShareAlike 4.0](LICENSE). You can use, change and share it, even commercially, if you credit this project and HomeRacker and share your version under the same license.
