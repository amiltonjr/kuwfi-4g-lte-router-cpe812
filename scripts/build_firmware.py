"""Firmware repackaging utility for KuWFi CPE812CAT6 (MT7628AN mtd5 partition).

Reads a stock mtd5 uImage (LZMA-compressed kernel with embedded XZ initramfs),
updates static web assets under /www, adapts the unused French language slot in
/bin/httpd to serve PtBR (js/ptbr.js), and packs a verified mtd5 image with valid
U-Boot CRC32 headers and explicit uncompressed kernel length.
"""

from __future__ import annotations

import argparse
import lzma
import os
import re
import struct
import subprocess
import tempfile
import time
import zlib

INITRAMFS_OFF = 0x54A000
INITRAMFS_END = 0x85CE78
INITRAMFS_MAX_XZ = INITRAMFS_END - INITRAMFS_OFF  # 3,223,160 bytes
MTD5_MAX_BYTES = 7012352
VMLINUX_EXPECTED_LEN = 8773344
SEVEN_ZIP_EXE = os.environ.get("SEVEN_ZIP_EXE", r"C:\Program Files\7-Zip\7z.exe")

_HTTPD_OLD_LANG_BLOCK = (
    b"Turkish\x00<SCRIPT language=JavaScript src=js/turkish.js></SCRIPT>\n"
    b"\x00\x00\x00\x00French\x00\x00<script language=JavaScript src=js/french.js></script>\n\x00"
)
_HTTPD_NEW_LANG_BLOCK = (
    b"Turkish\x00<SCRIPT language=JavaScript src=js/turkish.js></SCRIPT>\n"
    b"\x00\x00\x00\x00PtBR\x00\x00\x00\x00<script language=JavaScript src=js/ptbr.js></script>\n\x00\x00\x00"
)
_RC_OLD_NWSCANMODE = b'AT+QCFG="nwscanmode",0,1\x00'
_RC_NEW_NWSCANMODE = b'AT+QCFG="nwscanmode",3,1\x00'


def patch_httpd_bytes(raw: bytes) -> bytes:
    """Replace the unused French language table slot in /bin/httpd with PtBR -> js/ptbr.js."""
    assert len(_HTTPD_OLD_LANG_BLOCK) == len(_HTTPD_NEW_LANG_BLOCK)
    count = raw.count(_HTTPD_OLD_LANG_BLOCK)
    if count != 1:
        raise ValueError(f"Expected 1 French language slot in httpd, found {count}")
    return raw.replace(_HTTPD_OLD_LANG_BLOCK, _HTTPD_NEW_LANG_BLOCK, 1)


def patch_rc_bytes(raw: bytes) -> bytes:
    """Set default modem initialization scan mode in /sbin/rc to LTE-only (3,1)."""
    assert len(_RC_OLD_NWSCANMODE) == len(_RC_NEW_NWSCANMODE)
    count = raw.count(_RC_OLD_NWSCANMODE)
    if count != 1:
        raise ValueError(f"Expected 1 nwscanmode,0,1 entry in sbin/rc, found {count}")
    return raw.replace(_RC_OLD_NWSCANMODE, _RC_NEW_NWSCANMODE, 1)


def parse_cpio_entries(cpio: bytes) -> list[dict]:
    """Parse an SVR4 newc (070701) CPIO archive into metadata and payload entries."""
    entries = []
    pos = 0
    while pos < len(cpio):
        hdr = cpio[pos:pos + 110]
        if len(hdr) < 110 or hdr[:6] != b"070701":
            raise ValueError(f"Invalid CPIO newc header at {hex(pos)}")
        fields = [int(hdr[6 + i * 8:14 + i * 8], 16) for i in range(13)]
        ino, mode, uid, gid, nlink, mtime, filesize, devmaj, devmin, rdevmaj, rdevmin, namesize, check = fields
        name_start = pos + 110
        raw_name = cpio[name_start:name_start + namesize - 1]
        name = raw_name.decode("utf-8", errors="replace")
        data_start = (name_start + namesize + 3) & ~3
        next_pos = (data_start + filesize + 3) & ~3
        if name == "TRAILER!!!":
            break
        entries.append({
            "raw_name": raw_name,
            "name": name.lstrip("/"),
            "orig_name": name,
            "ino": ino,
            "mode": mode,
            "uid": uid,
            "gid": gid,
            "nlink": nlink,
            "mtime": mtime,
            "devmaj": devmaj,
            "devmin": devmin,
            "rdevmaj": rdevmaj,
            "rdevmin": rdevmin,
            "check": check,
            "data": cpio[data_start:data_start + filesize],
        })
        pos = next_pos
    return entries


def _pack_single_cpio(entry: dict) -> bytes:
    name_bytes = entry["orig_name"].encode("utf-8") + b"\x00"
    namesize = len(name_bytes)
    payload = entry["data"]
    filesize = len(payload)
    hdr = (
        f"070701"
        f"{entry['ino']:08X}"
        f"{entry['mode']:08X}"
        f"{entry['uid']:08X}"
        f"{entry['gid']:08X}"
        f"{entry['nlink']:08X}"
        f"{entry['mtime']:08X}"
        f"{filesize:08X}"
        f"{entry['devmaj']:08X}"
        f"{entry['devmin']:08X}"
        f"{entry['rdevmaj']:08X}"
        f"{entry['rdevmin']:08X}"
        f"{namesize:08X}"
        f"{entry['check']:08X}"
    ).encode("ascii")
    out = bytearray(hdr)
    out.extend(name_bytes)
    while len(out) % 4 != 0:
        out.append(0)
    out.extend(payload)
    while len(out) % 4 != 0:
        out.append(0)
    return bytes(out)


def pack_cpio_entries(entries: list[dict]) -> bytes:
    """Serialize CPIO entries and TRAILER!!! padded to a 512-byte boundary."""
    chunks = [_pack_single_cpio(e) for e in entries]
    trailer = {
        "orig_name": "TRAILER!!!",
        "ino": 0, "mode": 0, "uid": 0, "gid": 0, "nlink": 1, "mtime": 0,
        "devmaj": 0, "devmin": 0, "rdevmaj": 0, "rdevmin": 0, "check": 0,
        "data": b"",
    }
    chunks.append(_pack_single_cpio(trailer))
    raw = bytearray(b"".join(chunks))
    while len(raw) % 512 != 0:
        raw.append(0)
    return bytes(raw)


def _compact_pack_asset(rel: str, raw: bytes) -> bytes:
    """Strip non-functional whitespace/comments on edited CSS and i18n bundles during packing."""
    if rel in ("style.css", "menu.css"):
        txt = raw.decode("utf-8")
        txt = re.sub(r"/\*.*?\*/", "", txt, flags=re.S)
        lines = [ln.strip() for ln in txt.splitlines() if ln.strip()]
        return ("\n".join(lines) + "\n").encode("utf-8")
    if rel in ("js/en.js", "js/ptbr.js", "js/zhcn.js"):
        txt = raw.decode("utf-8")
        lines = []
        for ln in txt.splitlines():
            s = ln.strip()
            if not s:
                continue
            s = re.sub(r"^([A-Za-z0-9_.]+)\s*=\s*", r"\1=", s)
            lines.append(s)
        return ("\n".join(lines) + "\n").encode("utf-8")
    return raw


def _walk_www_files(www_dir: str) -> dict[str, bytes]:
    result = {}
    for dp, _, fns in os.walk(www_dir):
        for fn in sorted(fns):
            if fn.endswith("~"):
                continue
            full = os.path.join(dp, fn)
            rel = os.path.relpath(full, www_dir).replace("\\", "/")
            with open(full, "rb") as f:
                result["www/" + rel] = _compact_pack_asset(rel, f.read())
    return result


def compress_lzma_alone_uboot(raw_bytes: bytes) -> bytes:
    """Compress raw_bytes into U-Boot LZMA-alone format with an explicit 64-bit size header."""
    if not os.path.exists(SEVEN_ZIP_EXE):
        raise FileNotFoundError(
            f"7-Zip executable not found at {SEVEN_ZIP_EXE}. Set SEVEN_ZIP_EXE env var to 7z.exe."
        )
    with tempfile.TemporaryDirectory() as tmp:
        in_p = os.path.join(tmp, "vmlinux.bin")
        out_p = os.path.join(tmp, "vmlinux.7z")
        with open(in_p, "wb") as f:
            f.write(raw_bytes)
        subprocess.run(
            [SEVEN_ZIP_EXE, "a", "-t7z", "-m0=lzma:d25:lc3:lp0:pb2", "-mx=9", "-mhc=off", out_p, in_p],
            check=True,
            capture_output=True,
        )
        with open(out_p, "rb") as f:
            z = f.read()
        next_off, _ = struct.unpack_from("<QQ", z, 12)
        raw_stream = z[32:32 + next_off]
    alone = bytes([0x5D]) + struct.pack("<IQ", 1 << 25, len(raw_bytes)) + raw_stream
    if lzma.LZMADecompressor().decompress(alone) != raw_bytes:
        raise ValueError("Round-trip decompression verification failed for LZMA payload")
    return alone


def build_firmware(orig_fw_path: str, www_dir: str, out_fw_path: str) -> dict:
    """Build a verified mtd5 uImage binary from orig_fw_path using web files in www_dir."""
    with open(orig_fw_path, "rb") as f:
        orig = f.read()
    magic, _, _, orig_size, load, ep, _, os_t, arch, itype, comp = struct.unpack(">IIIIIIIBBBB", orig[:32])
    if magic != 0x27051956 or comp != 3:
        raise ValueError("Unsupported uImage header in source firmware")

    vmlinux = bytearray(lzma.LZMADecompressor().decompress(orig[64:64 + orig_size]))
    if len(vmlinux) != VMLINUX_EXPECTED_LEN:
        raise ValueError(f"Unexpected vmlinux length: {len(vmlinux)}")

    dec_xz = lzma.LZMADecompressor()
    cpio_bytes = dec_xz.decompress(bytes(vmlinux[INITRAMFS_OFF:INITRAMFS_END]))
    entries = parse_cpio_entries(cpio_bytes)

    new_www = _walk_www_files(www_dir)
    max_ino = max(e["ino"] for e in entries)
    seen_www = set()
    updated_entries = []

    for e in entries:
        nm = e["name"]
        if nm == "bin/httpd":
            e = dict(e)
            e["data"] = patch_httpd_bytes(e["data"])
            updated_entries.append(e)
            continue
        if nm == "sbin/rc":
            e = dict(e)
            e["data"] = patch_rc_bytes(e["data"])
            updated_entries.append(e)
            continue

        if nm.startswith("www/"):
            ftype = e["mode"] & 0o170000
            if ftype == 0o100000:
                if nm in new_www:
                    e = dict(e)
                    e["data"] = new_www[nm]
                    seen_www.add(nm)
                    updated_entries.append(e)
                continue
            updated_entries.append(e)
            continue

        updated_entries.append(e)

    existing_dirs = {e["name"] for e in updated_entries if (e["mode"] & 0o170000) == 0o040000}
    fixed_mtime = int(time.time())
    for rel_path in sorted(new_www.keys()):
        if rel_path in seen_www:
            continue
        parts = rel_path.split("/")[:-1]
        cur = ""
        for part in parts:
            cur = f"{cur}/{part}" if cur else part
            if cur not in existing_dirs:
                max_ino += 1
                updated_entries.append({
                    "orig_name": cur, "name": cur,
                    "ino": max_ino, "mode": 0o040755, "uid": 0, "gid": 0, "nlink": 2,
                    "mtime": fixed_mtime, "devmaj": 0, "devmin": 0, "rdevmaj": 0, "rdevmin": 0,
                    "check": 0, "data": b"",
                })
                existing_dirs.add(cur)
        max_ino += 1
        updated_entries.append({
            "orig_name": rel_path, "name": rel_path,
            "ino": max_ino, "mode": 0o100644, "uid": 0, "gid": 0, "nlink": 1,
            "mtime": fixed_mtime, "devmaj": 0, "devmin": 0, "rdevmaj": 0, "rdevmin": 0,
            "check": 0, "data": new_www[rel_path],
        })

    new_cpio = pack_cpio_entries(updated_entries)
    new_xz = lzma.compress(
        new_cpio,
        format=lzma.FORMAT_XZ,
        check=lzma.CHECK_CRC32,
        filters=[{"id": lzma.FILTER_LZMA2, "dict_size": 1 << 20, "preset": 9 | lzma.PRESET_EXTREME}],
    )
    if len(new_xz) > INITRAMFS_MAX_XZ:
        raise ValueError(f"XZ initramfs {len(new_xz)} bytes exceeds limit {INITRAMFS_MAX_XZ}")

    padded_xz = new_xz + b"\x00" * (INITRAMFS_MAX_XZ - len(new_xz))
    vmlinux[INITRAMFS_OFF:INITRAMFS_END] = padded_xz

    payload = compress_lzma_alone_uboot(bytes(vmlinux))
    dcrc = zlib.crc32(payload) & 0xFFFFFFFF
    now = int(time.time())
    img_name = b"Linux Kernel Image".ljust(32, b"\x00")
    hdr_zero = struct.pack(">IIIIIIIBBBB", 0x27051956, 0, now, len(payload), load, ep, dcrc, os_t, arch, itype, comp) + img_name
    hcrc = zlib.crc32(hdr_zero) & 0xFFFFFFFF
    hdr = struct.pack(">IIIIIIIBBBB", 0x27051956, hcrc, now, len(payload), load, ep, dcrc, os_t, arch, itype, comp) + img_name

    out_bytes = hdr + payload
    if len(out_bytes) > MTD5_MAX_BYTES:
        raise ValueError(f"uImage size {len(out_bytes)} bytes exceeds mtd5 max {MTD5_MAX_BYTES}")

    os.makedirs(os.path.dirname(os.path.abspath(out_fw_path)), exist_ok=True)
    with open(out_fw_path, "wb") as f:
        f.write(out_bytes)

    return {
        "cpio_len": len(new_cpio),
        "xz_len": len(new_xz),
        "xz_headroom": INITRAMFS_MAX_XZ - len(new_xz),
        "uimage_payload_len": len(payload),
        "total_len": len(out_bytes),
        "hcrc": hex(hcrc),
        "dcrc": hex(dcrc),
    }


def main() -> None:
    proj = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    parser = argparse.ArgumentParser(description="Build KuWFi CPE812CAT6 custom mtd5 firmware.")
    parser.add_argument(
        "--input",
        default=os.path.join(proj, "firmware", "original", "kuwfi-cpe812cat6-stock-mtd5.bin"),
        help="Path to the stock mtd5 firmware binary.",
    )
    parser.add_argument(
        "--www",
        default=os.path.join(proj, "src", "www"),
        help="Path to the web root directory.",
    )
    parser.add_argument(
        "--output",
        default=os.path.join(proj, "firmware", "release", "kuwfi-cpe812cat6-dark-ui-mtd5.bin"),
        help="Output path for the rebuilt mtd5 uImage.",
    )
    args = parser.parse_args()
    stats = build_firmware(args.input, args.www, args.output)
    print("Firmware build succeeded:", stats)


if __name__ == "__main__":
    main()
