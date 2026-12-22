# Web UI Architecture and Changes

## Dark-Mode Shell (`style.css`, `menu.css`, `navigatortab.js`)

The stock firmware uses fixed `800px` HTML tables sliced into background GIFs (`tl.gif`, `tb.gif`, `mb.gif`, `helpbk.gif`) with inline light attributes (`bgcolor="#FFFFFF"`, `<font color=blue>`, `<body bgcolor="#2930ab">`).

To modernize the interface across all `90+` `.asp` templates without altering backend CGI parameter contracts (`document.frmSetup` -> `apply.cgi`), all shell layout and navigation were unified inside `src/www/style.css` and `src/www/js/navigatortab.js`:

- **Viewport & Container**: Injects `<meta name="viewport" content="width=device-width, initial-scale=1">` and centers `.app-shell` (`min(1160px, calc(100% - 24px))`).
- **Dark Surface Palette**: Obsidian canvas (`#0b0f17`), card surfaces (`#131a26`), input controls (`#0f1623` / `#1b2434`), muted borders (`#273248`), primary accent (`#3b82f6`), and status colors (`#10b981`, `#f59e0b`, `#ef4444`).
- **CSS Grid & Mobile Adaptation**: `table.layout-shell-table` switches seamlessly from a two-column desktop grid (`minmax(0, 1fr) 260px`) to a single stacked column below `880px`, with horizontal-scroll pill navigation tabs and label-safe form wrapping below `680px`.
- **Legacy Markup Overrides**: CSS attribute selectors automatically neutralize remaining hardcoded white `bgcolor` cells and dark-blue/bright-red legacy `<font>` tags across unedited `.asp` pages.
- **Inline SVG Telemetry**: `show_sig_pic()` and `show_bat_pic()` generate `data:image/svg+xml` bar icons dynamically, ensuring `/bin/httpd` compatibility (which does not serve standalone `.svg` MIME types).

## Trilingual Support (`English`, `简体中文`, `Português (BR)`)

- `src/www/js/en.js`: Cleaned up spelling errors, missing translation keys, and formatting inconsistencies.
- `src/www/js/ptbr.js`: Complete Brazilian Portuguese pack aligned 1:1 with all keys in `en.js` and `zhcn.js`.
- `src/www/js/zhcn.js`: Synchronized with newly introduced keys (`wan3gpincode`, `navjshelpsms`, `navjshelpst_at`, Wi-Fi mode labels, scheduled reboot fields).
- `src/www/js/navigatortab.js`: Adds `PtBR` to `#ch_language` and fixes `cPage` fallback in `selectlanguage()`.
- `/bin/httpd` Language Table: `scripts/build_firmware.py` repurposes the fixed-length `"French"` -> `"js/french.js"` static language entry into `"PtBR"` -> `"js/ptbr.js"` so `nvram set language=PtBR` loads `js/ptbr.js` natively via `<% html_charset(); %>`.
- `/sbin/rc` Modem Scan Mode: `scripts/build_firmware.py` updates the boot initialization string `AT+QCFG="nwscanmode",0,1` to `AT+QCFG="nwscanmode",3,1` so the LTE-only modem lock persists automatically across scheduled and manual reboots.

## Exposed Controls and Targeted Page Updates

- **`src/www/st_restart.asp`**: Added a Daily Scheduled Reboot card exposing `reboot_enable`, `reboot_start_hour` (`0-23`), `reboot_start_min` (`0-59`), `cool_reboot_enable`, and `reboot_swapsim_enable` saved via `apply.cgi` (`action=Apply`), independent from the manual `Reboot` action button.
- **`src/www/js/navigatortab.js`**: Enabled `fluxctrl.asp` (Monthly Data Quota) under `arrWan_3G` and `sms.asp` (SMS Alerts & Remote Commands) under `arrService`, with contextual Quick Help descriptions added in `DisplayHelp()`.
- **`DisplayHead()` Pages**: Updated `index.asp`, `st_device.asp`, `st_firmware.asp`, `st_restore.asp`, `samba.asp`, and `video.asp` to call `RenderHeadShell(...)` instead of writing legacy `800px` sliced frame headers.
- **Status Dialogs**: Restyled `reboot.asp`, `u_success.asp`, and `do_cmd.asp` with `.dialog-page` and `.dialog-card` components.
