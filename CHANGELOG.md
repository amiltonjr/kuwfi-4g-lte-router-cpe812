# Changelog

All notable changes to the KuWFi CPE812CAT6 Dark UI custom firmware are documented here.

## [1.0.0] - 2026-12-22

### Added
- Responsive dark-mode theme across `src/www/style.css` and `src/www/menu.css` using obsidian surfaces (`#0b0f17`, `#131a26`, `#1b2434`), WCAG-friendly text contrast (`#e6edf6`), and responsive CSS Grid layout stacking below `880px`.
- Brazilian Portuguese (`PtBR`) language pack (`src/www/js/ptbr.js`) with complete key parity across `share`, `wan`, and `vpn` namespaces (`1,300+` localized strings).
- Scheduled daily reboot panel in `src/www/st_restart.asp` exposing `reboot_enable`, `reboot_start_hour` (`0-23`), `reboot_start_min` (`0-59`), `cool_reboot_enable`, and `reboot_swapsim_enable` alongside the manual reboot action.
- Navigation links in `src/www/js/navigatortab.js` for monthly cellular quota management (`fluxctrl.asp` under 3G/4G WAN) and SMS alerts/remote commands (`sms.asp` under Services).
- Inline SVG data-URI signal strength and battery indicators in `navigatortab.js`, replacing legacy GIF chrome strips.
- Automated Python firmware builder (`scripts/build_firmware.py`), unit test suite (`tests/test_firmware_build.py`, `tests/test_i18n_keys.py`), and local ASP/EJ preview server (`tests/mock_router_server.py`).

### Changed
- Unified page shell rendering (`RenderHeadShell`, `DisplayMenu`, `DisplayTitle`, `DisplayHelp`, `DisplaySubmit`, `DisplayTail`) inside `src/www/js/navigatortab.js`, and updated custom `DisplayHead()` overrides in `index.asp`, `st_device.asp`, `st_firmware.asp`, `st_restore.asp`, `samba.asp`, and `video.asp`.
- Replaced legacy blue/white full-screen status tables in `reboot.asp`, `u_success.asp`, and `do_cmd.asp` with dark `.dialog-card` containers.
- Updated `bin/httpd` language table slot `"French"` to `"PtBR"` (`js/ptbr.js`) at build time without changing executable code sections or binary size.
- Updated `sbin/rc` modem startup initialization from `AT+QCFG="nwscanmode",0,1` to `AT+QCFG="nwscanmode",3,1` so LTE-only scan lock persists across every reboot.
- Revised `src/www/js/en.js` strings for clarity, spelling consistency, and UTF-8 correctness, and updated `src/www/js/zhcn.js` for matching key parity.

### Removed
- Unreferenced legacy frame border and signal `.gif` assets (`46` files), duplicate editor backup files (`en.js~`, `zhcn.js~`), and unused `3G_Bridge.jpg` to keep XZ initramfs size within the `3,223,160`-byte kernel buffer.
