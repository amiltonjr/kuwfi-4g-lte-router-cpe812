"""Firmware image builder and uImage round-trip verification tests."""

import lzma
import os
import struct
import tempfile
import unittest
import zlib

from scripts.build_firmware import (
    INITRAMFS_END,
    INITRAMFS_MAX_XZ,
    INITRAMFS_OFF,
    MTD5_MAX_BYTES,
    VMLINUX_EXPECTED_LEN,
    build_firmware,
    parse_cpio_entries,
    patch_httpd_bytes,
    patch_rc_bytes,
)

PROJ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORIG_FW = os.path.join(PROJ, "firmware", "original", "kuwfi-cpe812cat6-stock-mtd5.bin")
WWW_DIR = os.path.join(PROJ, "src", "www")


class TestFirmwareBuilder(unittest.TestCase):
    def test_patch_httpd_ptbr_preserves_length_and_rodata_slots(self):
        with open(ORIG_FW, "rb") as f:
            orig = f.read()
        size = struct.unpack(">IIII", orig[:16])[3]
        vmlinux = lzma.LZMADecompressor().decompress(orig[64:64 + size])
        cpio = lzma.LZMADecompressor().decompress(vmlinux[INITRAMFS_OFF:INITRAMFS_END])
        entries = {e["name"]: e for e in parse_cpio_entries(cpio)}
        httpd_raw = entries["bin/httpd"]["data"]

        patched = patch_httpd_bytes(httpd_raw)
        self.assertEqual(len(patched), len(httpd_raw))
        self.assertIn(b"PtBR\x00", patched)
        self.assertIn(b"src=js/ptbr.js>", patched)
        self.assertNotIn(b"js/french.js", patched)

        rc_raw = entries["sbin/rc"]["data"]
        rc_patched = patch_rc_bytes(rc_raw)
        self.assertEqual(len(rc_patched), len(rc_raw))
        self.assertIn(b'AT+QCFG="nwscanmode",3,1\x00', rc_patched)
        self.assertNotIn(b'AT+QCFG="nwscanmode",0,1\x00', rc_patched)

    def test_build_firmware_valid_uimage_and_roundtrip_extract(self):
        with tempfile.TemporaryDirectory() as tmp:
            out_fw = os.path.join(tmp, "test_firmware_roundtrip.bin")
            info = build_firmware(ORIG_FW, WWW_DIR, out_fw)
            self.assertLessEqual(info["xz_len"], INITRAMFS_MAX_XZ)
            self.assertLessEqual(info["total_len"], MTD5_MAX_BYTES)

            with open(out_fw, "rb") as f:
                fw = f.read()
            magic, hcrc, _, size, load, ep, dcrc, _, _, _, comp = struct.unpack(">IIIIIIIBBBB", fw[:32])
            self.assertEqual(magic, 0x27051956)
            self.assertEqual(load, 0x80000000)
            self.assertEqual(ep, 0x8000C310)
            self.assertEqual(comp, 3)

            hdr_zero = fw[:4] + b"\x00\x00\x00\x00" + fw[8:64]
            self.assertEqual(zlib.crc32(hdr_zero) & 0xFFFFFFFF, hcrc)
            payload = fw[64:64 + size]
            self.assertEqual(zlib.crc32(payload) & 0xFFFFFFFF, dcrc)

            props, dict_sz, uncomp_sz = struct.unpack("<BIQ", payload[:13])
            self.assertEqual(props, 0x5D)
            self.assertEqual(dict_sz, 33554432)
            self.assertEqual(uncomp_sz, VMLINUX_EXPECTED_LEN)

            vmlinux = lzma.LZMADecompressor().decompress(payload)
            self.assertEqual(len(vmlinux), VMLINUX_EXPECTED_LEN)

            cpio = lzma.LZMADecompressor().decompress(vmlinux[INITRAMFS_OFF:INITRAMFS_END])
            entries = {e["name"]: e for e in parse_cpio_entries(cpio)}
            self.assertIn("bin/httpd", entries)
            self.assertIn("PtBR\x00", entries["bin/httpd"]["data"].decode("latin1"))
            self.assertIn("sbin/rc", entries)
            self.assertIn(b'AT+QCFG="nwscanmode",3,1\x00', entries["sbin/rc"]["data"])
            self.assertIn("www/R3G.cfg", entries)
            self.assertIn("www/index.asp", entries)
            self.assertIn("www/js/ptbr.js", entries)
            self.assertIn("www/style.css", entries)
            self.assertIn("www/st_restart.asp", entries)
            self.assertIn("dev/console", entries)


if __name__ == "__main__":
    unittest.main()
