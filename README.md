# KuWFi CPE812CAT6 Dark UI Firmware

Custom `mtd5` firmware and responsive dark-mode web UI for the KuWFi CPE812CAT6 LTE CPE router (MediaTek MT7628AN, 580 MHz MIPS 24Kc, 8 MB SPI NOR flash).

## Highlights

- **Responsive Dark-Mode UI**: Rebuilt `style.css` and `navigatortab.js` with obsidian surfaces (`#0b0f17`, `#131a26`, `#1b2434`), WCAG-friendly contrast, responsive CSS Grid layout (stacking cleanly on mobile viewports below `880px`), horizontal-scroll pill navigation, and inline SVG status icons.
- **Trilingual Support**: Full `English`, `简体中文` (`Chinese`), and `Português (BR)` (`PtBR`) language packs with 100% key parity across `share`, `wan`, and `vpn` namespaces (`src/www/js/en.js`, `src/www/js/zhcn.js`, `src/www/js/ptbr.js`).
- **Exposed Device Controls**:
  - **Scheduled Daily Reboot (`st_restart.asp`)**: Configure `reboot_enable`, 24-hour schedule (`reboot_start_hour` / `reboot_start_min`), `cool_reboot_enable`, and `reboot_swapsim_enable` independently from immediate manual restarts.
  - **Cellular Data Quota (`fluxctrl.asp`)**: Monthly usage limits and threshold alerts exposed under `3G/4G WAN`.
  - **SMS Alerts and Commands (`sms.asp`)**: Alert numbers, status templates, and remote SMS command triggers exposed under `Services`.
- **Kernel and Binary Preservation**: All Linux kernel executable code, drivers, device nodes, and userland binaries from the stock firmware remain unmodified, except:
  - Adapting the unused `"French"` language table slot in `bin/httpd` to `"PtBR"` (`js/ptbr.js`).
  - Updating the default modem startup initialization command in `sbin/rc` from `AT+QCFG="nwscanmode",0,1` (Auto) to `AT+QCFG="nwscanmode",3,1` (LTE-only) so 4G-only lock persists across reboots.

## Repository Structure

```text
.
├── CHANGELOG.md
├── README.md
├── docs/
│   ├── BUILD.md          # Image format constraints and build instructions
│   ├── FLASHING.md       # Safe SSH flashing workflow and U-Boot recovery notes
│   └── UI-CHANGES.md     # Theme architecture, i18n layout, and modified ASP pages
├── firmware/
│   ├── SHA256SUMS.txt
│   ├── original/
│   │   └── kuwfi-cpe812cat6-stock-mtd5.bin    (7,012,352 bytes)
│   └── release/
│       └── kuwfi-cpe812cat6-dark-ui-mtd5.bin  (5,087,601 bytes)
├── scripts/
│   └── build_firmware.py # Repackages /www and updates httpd language slot into mtd5 uImage
├── src/www/              # Web interface assets (ASP, CSS, JavaScript, images)
└── tests/
    ├── mock_router_server.py # Local ASP/EJ preview server for UI verification
    ├── test_firmware_build.py
    └── test_i18n_keys.py
```

## Quick Start

### 1. Preview Web UI Locally

Start the built-in mock ASP/EJ server with synthetic sample telemetry:

```bash
python tests/mock_router_server.py --port 18080
```

Then open `http://127.0.0.1:18080/index.asp` in your browser.

### 2. Run Verification Tests

```bash
python -m unittest discover -s tests -v
```

Validates three-way language key alignment, JavaScript syntax via Node.js, `httpd` language table slot sizing, XZ initramfs size budget (`<= 3,223,160` bytes), and full U-Boot `uImage` round-trip extraction.

### 3. Rebuild Firmware Binary

Requirements: Python 3.10+, Node.js, and 7-Zip (`7z.exe`, configurable via `SEVEN_ZIP_EXE`).

```bash
python scripts/build_firmware.py
```

See [docs/BUILD.md](docs/BUILD.md) and [docs/FLASHING.md](docs/FLASHING.md) for container specifications and verified flashing/recovery procedures.

## Release Checksums

| Artifact | Size (bytes) | SHA-256 |
| --- | ---: | --- |
| `firmware/original/kuwfi-cpe812cat6-stock-mtd5.bin` | 7,012,352 | `ae531d40643a1984b8a7294418430324cfec54cd130f144dcf5d337dfcc9944b` |
| `firmware/release/kuwfi-cpe812cat6-dark-ui-mtd5.bin` | 5,087,209 | `a720e515011e6b8c4d1fb8ff38413be53bc68352b1880d2cabb1b694406916c2` |
