"""Local ASP/EJ preview web server for UI verification without hardware.

Serves files from ``src/www`` using synthetic sample device telemetry,
evaluating ``<% ... %>`` server tags and handling ``apply.cgi`` language
switches and scheduled reboot updates in memory.
"""

from __future__ import annotations

import argparse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import re
import threading
import time
import urllib.parse

REPO_ROOT = Path(__file__).resolve().parent.parent
WWW_ROOT = REPO_ROOT / "src" / "www"

LANG_SCRIPT_MAP = {
    "English": "js/en.js",
    "Chinese": "js/zhcn.js",
    "PtBR": "js/ptbr.js",
}

CONTENT_TYPES = {
    ".asp": "text/html; charset=utf-8",
    ".htm": "text/html; charset=utf-8",
    ".html": "text/html; charset=utf-8",
    ".css": "text/css; charset=utf-8",
    ".js": "application/javascript; charset=utf-8",
    ".gif": "image/gif",
    ".png": "image/png",
    ".jpg": "image/jpeg",
    ".jpeg": "image/jpeg",
    ".ico": "image/x-icon",
    ".bmp": "image/bmp",
    ".txt": "text/plain; charset=utf-8",
}

EJ_PATTERN = re.compile(r"<%\s*(.*?)\s*%>", re.S)


def default_lab_state() -> dict[str, str]:
    """Return clean generic lab defaults for all UI ASP templates."""
    return {
        "language": "English",
        "BaseMode": "0",
        "usb_sel3g": "0",
        "wan_proto": "5",
        "wan_conn_status": "1",
        "wan_ipaddr": "10.64.0.10",
        "wan_netmask": "255.255.255.252",
        "wan_gateway": "10.64.0.9",
        "wan_dns": "1.1.1.1 8.8.8.8",
        "wan_dns1": "1.1.1.1",
        "wan_dns2": "8.8.8.8",
        "cur_wan_dns1": "1.1.1.1",
        "cur_wan_dns2": "8.8.8.8",
        "wan_conn_time": "14825",
        "wan_hwaddr": "02:00:00:00:01:02",
        "lan_ipaddr": "192.168.199.1",
        "lan_netmask": "255.255.255.0",
        "http_lanport": "80",
        "http_wanport": "8080",
        "dhcp_server_enable": "1",
        "dhcp_enable": "1",
        "dhcp_start": "192.168.199.100",
        "dhcp_end": "192.168.199.199",
        "dhcp_lease": "1440",
        "mac_clone_enable": "0",
        "lan_clone_enable": "0",
        "wan_dns_enable": "1",
        "backup4g_network": "0",
        "modem_embbed": "1",
        "ApClientBridgeEnable": "0",
        "selectdail_uart": "0",
        "hotplug_action": "add",
        "hotplug_support": "1",
        "hotplug_vid": "2c7c",
        "hotplug_pid": "0125",
        "hotplug_3gtype": "1",
        "csq_str": "31",
        "current_3g_sim": "0",
        "current_3g_service": "2",
        "at_display_str3": "860000000000001",
        "sys_online_user": "4",
        "sys_time": "2026-12-22 12:00:00",
        "flux_datefree": "12",
        "flux_alarm": "0",
        "software_version": "2.2.1.5",
        "boot_version": "1.1.3",
        "hardware_version": "MT7628AN v1",
        "serial_number": "LAB000000001",
        "router_name": "CPE-4G",
        "current_3g_csq": "28",
        "current_3g_opt": "Carrier LTE",
        "current_3g_type": "LTE",
        "current_3g_roam": "Home",
        "current_network_service": "LTE",
        "hotplug_3gvid": "2c7c",
        "hotplug_3gpid": "0125",
        "flux_current": str(428 * 1024 * 1024),
        "flux_monthused": str(6420 * 1024 * 1024),
        "flux3g_enable": "1",
        "flux_monthlimit": "30720",
        "flux_monthalarm": "80",
        "flux_tradedate": "3",
        "flux3g_alarm": "1",
        "upgrade_result": "0",
        "reboot_enable": "1",
        "reboot_start_hour": "4",
        "reboot_start_min": "5",
        "cool_reboot_enable": "1",
        "reboot_swapsim_enable": "0",
        "reboot_mins": "0",
        "router_mode": "0",
        "remote_management": "0",
        "remote_telnet_enable": "0",
        "sshd_enable": "1",
        "sshd_port": "22",
        "syslogd_enable": "0",
        "upnp_enable": "0",
        "igmp_enable": "0",
        "Check_3G_Module_Enable": "0",
        "internel3GEn": "1",
        "WirelessEnable": "1",
        "WirelessMode": "9",
        "SSID1": "CPE-4G-Lab",
        "Channel": "0",
        "HT_BW": "1",
        "HT_GI": "1",
        "auto_dial_3g": "1",
        "auto_sel3g": "1",
        "ISP_3g": "4",
        "apn_name_3g": "internet.example",
        "dial_number_3g": "*99#",
        "wan_check_mode": "0",
        "ntp_server": "pool.ntp.org",
    }


def render_ej(expr: str, state: dict[str, str], req_path: str, client_ip: str) -> str:
    expr = expr.strip()

    if expr.startswith("html_charset"):
        lang = state.get("language", "English")
        js_path = LANG_SCRIPT_MAP.get(lang, "js/en.js")
        return (
            '<meta http-equiv="Content-Type" content="text/html; charset=utf-8">\n'
            f'<script language="JavaScript" src="{js_path}"></script>\n'
        )

    m_nvram = re.match(r'^nvram_get\(\s*["\']([^"\']+)["\']\s*\)\s*;?$', expr)
    if m_nvram:
        key = m_nvram.group(1).strip()
        return state.get(key, "")

    if expr.startswith("runtime_var"):
        lan_ip = state.get("lan_ipaddr", "192.168.199.1")
        lang = state.get("language", "English")
        return "\n".join(
            [
                f'var lan_ip="{lan_ip}";',
                f'var lan_netmask="{state.get("lan_netmask", "255.255.255.0")}";',
                f'var langchoose="{lang}";',
                'var netip=lan_ip.split(".");',
                f'var soft_version="{state.get("software_version", "2.2.1.5")}";',
                f'var language1="{lang}";',
                f'var sele_3g="{state.get("wan_proto", "5")}";',
                f'var signalstrength="{state.get("current_3g_csq", "24")}";',
                f'var wan_proto="{state.get("wan_proto", "5")}";',
                f'var operatorName="{state.get("current_3g_opt", "Carrier LTE")}";',
                f'var wantype="{state.get("current_3g_type", "LTE")}";',
                f'var roamtype="{state.get("current_3g_roam", "Home")}";',
                f'var hw_ver="{state.get("hardware_version", "MT7628AN v1")}";',
                f'var http_lanport="{state.get("http_lanport", "80")}";',
                f'var http_wanport="{state.get("http_wanport", "8080")}";',
                f'var http_client_ip="{client_ip}";',
                f'var runtime_wan_ip="{state.get("wan_ipaddr", "10.64.0.10")}";',
                f'var usb_product="{state.get("hotplug_3gvid", "2c7c")}:{state.get("hotplug_3gpid", "0125")}";',
                f'var service_type="{state.get("current_network_service", "LTE")}";',
                f'var basemode="{state.get("BaseMode", "0")}";',
            ]
        )

    if expr.startswith("AllISPList"):
        return '"Sample Carrier A|user|pass|W|*99#|internet.a","Sample Carrier B|user|pass|W|*99#|internet.b"'
    if expr.startswith("dumpleases"):
        return '"LAN-Gateway;192.168.199.2;02:00:00:00:02:01;86400;1","Workstation;192.168.199.100;02:00:00:00:03:01;86400;1"'
    if expr.startswith("dumplogs"):
        return "2026-12-22 04:05:00 [rc] Scheduled daily reboot completed.\n2026-12-22 04:06:12 [lte] Modem registered on LTE (CSQ 24)."
    if expr.startswith("get_web_page_name"):
        return state.get("_last_submit_button", req_path.lstrip("/") or "index.asp")
    if expr.startswith("cpu_type_show"):
        return "MIPS 24Kc 580MHz"
    if expr.startswith("sys_run_time"):
        return "14825"
    if expr.startswith("cpu_loadavg"):
        return "0.18"
    if expr.startswith("mem_used"):
        return "42"
    if expr.startswith("session_used"):
        return "19"
    if expr.startswith("sys_current_time"):
        return time.strftime("%Y-%m-%d %H:%M:%S")
    if expr.startswith("wan_keep_time"):
        return "14825"
    if expr.startswith("show_usb_manufacturer"):
        return "Quectel"
    if expr.startswith("show_usb_product"):
        return "EC25-EUX"
    if expr.startswith("getFluxcurDate"):
        return time.strftime("%Y-%m-%d")
    if expr.startswith("getFluxmonthDate"):
        return time.strftime("%Y-%m")
    if expr.startswith("show_cur_lanmac"):
        return "02:00:00:00:01:00"
    if expr.startswith("show_http_clientmac"):
        return "02:00:00:00:03:01"
    if expr.startswith("aspGetInfo"):
        return state.get("software_version", "2.2.1.5")
    return ""


class RouterMockHandler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, format: str, *args: object) -> None:
        return

    def _send_bytes(self, status: int, content_type: str, data: bytes) -> None:
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-cache")
        self.end_headers()
        self.wfile.write(data)

    def _serve_path(self, raw_path: str, params: dict[str, list[str]]) -> None:
        parsed = urllib.parse.urlparse(raw_path)
        rel = urllib.parse.unquote(parsed.path.lstrip("/")) or "index.asp"
        server_state: dict[str, str] = self.server.nvram  # type: ignore[attr-defined]
        lock: threading.Lock = self.server.state_lock  # type: ignore[attr-defined]

        if rel.endswith("apply.cgi") or rel.endswith("upgrade.cgi"):
            action = (params.get("action", [""])[0] or "").strip()
            submit_btn = (params.get("submit_button", ["index.asp"])[0] or "index.asp").strip()
            if "." not in submit_btn:
                submit_btn = f"{submit_btn}.asp"

            with lock:
                if action == "ChangeLanguage":
                    new_lang = params.get("language", ["English"])[0]
                    if new_lang in LANG_SCRIPT_MAP:
                        server_state["language"] = new_lang
                elif action == "Reboot":
                    server_state["_last_submit_button"] = submit_btn
                    submit_btn = "reboot.asp"
                else:
                    skip = {"submit_button", "action", "change_action", "language"}
                    for k, vals in params.items():
                        if k not in skip and vals:
                            server_state[k] = vals[-1]
                    server_state["_last_submit_button"] = submit_btn

            self.send_response(302)
            self.send_header("Location", f"/{submit_btn}")
            self.send_header("Content-Length", "0")
            self.end_headers()
            return

        target = (WWW_ROOT / rel).resolve()
        if not str(target).startswith(str(WWW_ROOT.resolve())) or not target.is_file():
            self._send_bytes(404, "text/plain; charset=utf-8", f"Not Found: {rel}".encode("utf-8"))
            return

        ext = target.suffix.lower()
        ctype = CONTENT_TYPES.get(ext, "application/octet-stream")
        if ext in (".asp", ".htm", ".html"):
            raw_text = target.read_bytes().decode("utf-8", errors="replace")
            with lock:
                rendered = EJ_PATTERN.sub(
                    lambda m: render_ej(m.group(1), server_state, parsed.path, self.client_address[0]),
                    raw_text,
                )
            self._send_bytes(200, ctype, rendered.encode("utf-8"))
        else:
            self._send_bytes(200, ctype, target.read_bytes())

    def do_GET(self) -> None:
        parsed = urllib.parse.urlparse(self.path)
        params = urllib.parse.parse_qs(parsed.query, keep_blank_values=True)
        self._serve_path(self.path, params)

    def do_POST(self) -> None:
        length = int(self.headers.get("Content-Length", "0") or "0")
        body = self.rfile.read(length) if length > 0 else b""
        params = urllib.parse.parse_qs(body.decode("utf-8", errors="replace"), keep_blank_values=True)
        self._serve_path(self.path, params)


class MockRouterServer(ThreadingHTTPServer):
    allow_reuse_address = True

    def __init__(self, server_address: tuple[str, int], nvram: dict[str, str]):
        self.nvram = nvram
        self.state_lock = threading.Lock()
        super().__init__(server_address, RouterMockHandler)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mock KuWFi CPE812CAT6 web server")
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=18080)
    args = parser.parse_args()

    httpd = MockRouterServer((args.host, args.port), default_lab_state())
    print(f"Mock web UI server listening on http://{args.host}:{args.port}/index.asp", flush=True)
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        httpd.server_close()


if __name__ == "__main__":
    main()
