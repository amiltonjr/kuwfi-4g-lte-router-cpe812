# Build Guide

## Prerequisites

- **Python 3.10+** (standard library `lzma`, `zlib`, `struct`, and `unittest`)
- **7-Zip** (`C:\Program Files\7-Zip\7z.exe` by default, or set `SEVEN_ZIP_EXE` to your `7z` executable)
- **Node.js** (required by `tests/test_i18n_keys.py` to parse JavaScript language packs in a clean VM context)

## Firmware Container Constraints

The target hardware runs a MediaTek MT7628AN SoC (8 MB SPI NOR flash, `mtd5` firmware partition size `7,012,352` bytes). Boot integrity requires preserving every container boundary:

1. **Kernel + Initramfs Size**: `vmlinux.bin` is fixed at `8,773,344` bytes. Its embedded XZ-compressed `070701` newc `cpio` archive sits at offset `0x54A000..0x85CE78` (`3,223,160` bytes maximum, zero-padded to the end of the slot) using `CHECK_CRC32` and a `1 MiB` LZMA2 dictionary.
2. **U-Boot LZMA-Alone Header**: U-Boot 1.1.3 requires explicit 64-bit little-endian uncompressed size (`8,773,344`) at bytes `[5:13]` of the LZMA-alone stream (`0x5D`, dictionary size `32 MiB`) without an end-of-payload marker. Standard Python `lzma.FORMAT_ALONE` uses `-1` plus EOPM, so `scripts/build_firmware.py` invokes 7-Zip (`-m0=lzma:d25:lc3:lp0:pb2 -mx=9 -mhc=off`) and builds the 13-byte header explicitly, then self-verifies decompression with `liblzma`.
3. **U-Boot `uImage` Envelope**: 64-byte big-endian header (`magic=0x27051956`, `load=0x80000000`, `ep=0x8000C310`, `comp=3`) with header and data `CRC32` checksums. Total output must not exceed `7,012,352` bytes.

## Building the Release Image

From the repository root:

```bash
python scripts/build_firmware.py
```

Custom paths can be supplied with CLI arguments:

```bash
python scripts/build_firmware.py --input firmware/original/kuwfi-cpe812cat6-stock-mtd5.bin --www src/www --output firmware/release/kuwfi-cpe812cat6-dark-ui-mtd5.bin
```

During packing, `scripts/build_firmware.py` safely trims non-functional comments and line whitespace from `style.css`, `menu.css`, `js/en.js`, `js/ptbr.js`, and `js/zhcn.js` inside the CPIO archive while keeping readable formatting in `src/www/`.

## Running Tests and Local Preview

Run all automated tests (language key parity, JS syntax checks, and full firmware round-trip build verification):

```bash
python -m unittest discover -s tests -v
```

Start the local ASP/EJ preview web server on `http://127.0.0.1:18080/index.asp`:

```bash
python tests/mock_router_server.py --port 18080
```
