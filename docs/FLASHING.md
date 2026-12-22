# Flashing and Recovery Guide

> **Warning**: Flashing custom firmware carries risk. Back up your live `mtd0`..`mtd6` flash partitions and NVRAM configuration off-device before making any changes.

## Image Format vs. Web Upgrade (`upgrade.cgi`)

The output binary `firmware/release/kuwfi-cpe812cat6-dark-ui-mtd5.bin` is a **raw `mtd5` partition image** starting directly with the `uImage` magic header (`0x27051956`).

The router web page (`st_firmware.asp` -> `upgrade.cgi`) validates a 28-byte vendor container prefix (`R3G2` header) before flashing. Because this release produces the raw `mtd5` `uImage` directly, flash it over SSH using `/dev/mtdblock5` rather than uploading through `upgrade.cgi`.

## Safe Flashing Procedure (via SSH)

Because the running kernel executes its root filesystem completely from RAM (`root=/dev/ram0`), `/dev/mtd5` is not read after boot. You can write and verify `mtd5` bit-for-bit before triggering a reboot.

1. **Pad to 64 KiB Erase Boundary (Optional but Recommended)**

   The SPI NOR erase block size on `mtd5` (`0x006b0000`, `7,012,352` bytes) is `65,536` bytes (`0x10000`). Padding `kuwfi-cpe812cat6-dark-ui-mtd5.bin` with `0xFF` to the next `64 KiB` multiple aligns the tail write cleanly without affecting U-Boot `CRC32` checks (which only inspect `[0 : uImage_size + 64]`).

2. **Stage in `/tmp` RAM and Verify Transfer**

   Check `free` on the router (at least `~10 MB` free RAM recommended) and stream the image to `/tmp/fw_custom.bin`, then verify its `SHA-256` matches the local file before touching flash.

3. **Write `/dev/mtdblock5` and Read Back `/dev/mtd5`**

   ```sh
   sync
   cat /tmp/fw_custom.bin > /dev/mtdblock5
   sync
   ```

   Stream `/dev/mtd5` back to your workstation over SSH and verify that the first `N` bytes (exact byte length of `kuwfi-cpe812cat6-dark-ui-mtd5.bin`) match the expected `SHA-256` checksum **before** rebooting.

4. **Reboot Only After Verification**

   ```sh
   rm -f /tmp/fw_custom.bin && sync && /sbin/reboot
   ```

   Wait approximately 65 to 90 seconds for kernel decompression, init startup, web UI (`httpd`), and cellular modem registration. Existing NVRAM settings (`mtd1` Config) remain untouched.

## Recovery and Contingency

- **Pre-Reboot Write Failure**: If readback verification of `/dev/mtd5` fails before rebooting, keep the router powered on and write `firmware/original/kuwfi-cpe812cat6-stock-mtd5.bin` back to `/dev/mtdblock5`, verify its `SHA-256` (`ae531d40643a1984b8a7294418430324cfec54cd130f144dcf5d337dfcc9944b`), and only reboot once verified.
- **Bootloader TFTP / Serial Recovery**: U-Boot 1.1.3 (`mtd0`) includes interactive boot menu options (`UART 57600 8N1`):
  - Option `2`: Load system image via TFTP and write to flash (`ipaddr=10.10.10.123`, `serverip=10.10.10.3`).
  - Option `7`: Load system image over serial line (`loadb`, Kermit mode) and write to flash.
