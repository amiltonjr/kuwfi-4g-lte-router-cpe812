# KuWFi CPE812CAT6 dark UI firmware

Custom `mtd5` firmware and dark-mode web interface for the KuWFi CPE812CAT6 LTE CPE router (MediaTek MT7628AN, 580 MHz MIPS 24Kc, 8 MB SPI NOR flash).

## What changed

The web interface in `src/www/style.css` and `src/www/js/navigatortab.js` replaces the original `800px` sliced GIF tables with dark surfaces (`#0b0f17`, `#131a26`, `#1b2434`), readable contrast, and a CSS Grid layout that switches to a single stacked column below `880px`. Navigation tabs scroll horizontally on narrow screens, and status icons render as inline SVG data URIs because `bin/httpd` does not serve standalone `.svg` files.

Language selection now covers `English`, `简体中文` (`Chinese`), and `Português (BR)` (`PtBR`) across `src/www/js/en.js`, `src/www/js/zhcn.js`, and `src/www/js/ptbr.js` with matching keys in `share`, `wan`, and `vpn`. Several controls already supported by the router firmware are exposed in the menus and UI:

- Daily auto-reboot scheduling in `src/www/st_restart.asp` (`reboot_enable`, 24-hour `reboot_start_hour` and `reboot_start_min`, `cool_reboot_enable`, and `reboot_swapsim_enable`), separate from the manual reboot button
- Monthly cellular data quota tracking and alerts in `src/www/fluxctrl.asp`, enabled under `3G/4G WAN`
- SMS alerts and remote SMS commands in `src/www/sms.asp`, enabled under `Services`

All Linux kernel code, drivers, device nodes, and userland executables stay identical to the stock image, with two surgical string updates applied at build time:

1. In `bin/httpd`, the unused `"French"` language table slot becomes `"PtBR"` pointing to `js/ptbr.js`.
2. In `sbin/rc`, the modem startup initialization command `AT+QCFG="nwscanmode",0,1` becomes `AT+QCFG="nwscanmode",3,1` so LTE-only mode persists across reboots.

## Screenshots

Status overview on desktop (`index.asp`):

![Status overview on desktop](docs/images/status-desktop.png)

Scheduled daily reboot controls (`st_restart.asp`):

![Scheduled daily reboot controls](docs/images/scheduled-reboot-desktop.png)

Monthly cellular data quota configuration (`fluxctrl.asp`):

![Monthly cellular data quota settings](docs/images/quota-desktop.png)

Responsive mobile layout at 390px (`index.asp`):

![Responsive status overview on mobile](docs/images/status-mobile.png)

## Repository layout

```text
.
├── CHANGELOG.md
├── README.md
├── docs/
│   ├── BUILD.md
│   ├── FLASHING.md
│   ├── UI-CHANGES.md
│   └── images/
│       ├── quota-desktop.png
│       ├── scheduled-reboot-desktop.png
│       ├── status-desktop.png
│       └── status-mobile.png
├── firmware/
│   ├── SHA256SUMS.txt
│   ├── original/
│   │   └── kuwfi-cpe812cat6-stock-mtd5.bin    (7,012,352 bytes)
│   └── release/
│       └── kuwfi-cpe812cat6-dark-ui-mtd5.bin  (5,087,209 bytes)
├── scripts/
│   └── build_firmware.py
├── src/www/
└── tests/
    ├── mock_router_server.py
    ├── test_firmware_build.py
    └── test_i18n_keys.py
```

## Quick start

Preview the UI locally without router hardware using the mock ASP/EJ server and synthetic telemetry:

```bash
python tests/mock_router_server.py --port 18080
```

Open `http://127.0.0.1:18080/index.asp` in a browser to inspect the interface.

Run the verification suite to check three-way translation key parity, JavaScript syntax in Node.js, `httpd` and `rc` string patch lengths, XZ initramfs size bounds (`<= 3,223,160` bytes), and U-Boot `uImage` round-trip extraction:

```bash
python -m unittest discover -s tests -v
```

Rebuild `firmware/release/kuwfi-cpe812cat6-dark-ui-mtd5.bin` (requires Python 3.10+, Node.js, and 7-Zip via `7z.exe` or `SEVEN_ZIP_EXE`):

```bash
python scripts/build_firmware.py
```

Read [docs/BUILD.md](docs/BUILD.md) for container format constraints and [docs/FLASHING.md](docs/FLASHING.md) for SSH flashing and U-Boot recovery steps.

## Release checksums

| Artifact | Size (bytes) | SHA-256 |
| --- | ---: | --- |
| `firmware/original/kuwfi-cpe812cat6-stock-mtd5.bin` | 7,012,352 | `ae531d40643a1984b8a7294418430324cfec54cd130f144dcf5d337dfcc9944b` |
| `firmware/release/kuwfi-cpe812cat6-dark-ui-mtd5.bin` | 5,087,209 | `a720e515011e6b8c4d1fb8ff38413be53bc68352b1880d2cabb1b694406916c2` |
