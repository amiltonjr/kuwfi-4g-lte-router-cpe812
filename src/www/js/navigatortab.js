(function () {
  if (document.head && !document.querySelector('meta[name="viewport"]')) {
    var meta = document.createElement("meta");
    meta.name = "viewport";
    meta.content = "width=device-width, initial-scale=1";
    document.head.appendChild(meta);
  }
})();

var arrdim = 2;
var webwidth = 800;
var maxmenuItem = 11;

var arrWan_3G = new Array(
  share.navjswansetup, "wan_3g.asp",
  share.fluxsetting, "fluxctrl.asp",
  share.navjsbreakdetec, "WAN_monitor.asp",
  share.navjsddns, "ddns.asp",
  share.atinfo, "st_at.asp"
);

var arrWan_standard = new Array(
  share.navjswansetup, "wan_setup.asp",
  share.navjsbreakdetec, "WAN_monitor.asp",
  share.navjsmacclone, "WAN_mac_clone.asp",
  share.navjsddns, "ddns.asp"
);

var arrWan_wificlient = new Array(
  share.navjswansetup, "wifiwan_setup.asp",
  share.navjsbreakdetec, "WAN_monitor.asp",
  share.navjsmacclone, "WAN_mac_clone.asp",
  share.navjsddns, "ddns.asp"
);

var arrWan_apclient = new Array(
  share.navjswansetup, "apwan_setup.asp",
  share.navjsbreakdetec, "WAN_monitor.asp",
  share.navjsmacclone, "WAN_mac_clone.asp",
  share.navjsddns, "ddns.asp"
);

var arrLan = new Array(
  share.navjsbasicsetup, "LAN_DHCPS.asp",
  share.navjsbinding, "LAN_DHCP_static.asp",
  share.navjsstatustable, "LAN_DHCP_clients.asp"
);

var arrLan_AP = new Array(
  share.navjsscanwifi, "apclient_scan.asp",
  share.navjsbasicsetup, "LAN_DHCPS_AP.asp"
);

var arrWlan = new Array(
  share.wlbasicwlsetup, "wlan_basic.asp",
  share.wlsecurwlsecurity, "wlan_security.asp",
  share.navjsadvancesetup, "wlan_advanced.asp",
  share.navjswps, "wlan_wps.asp",
  share.navjstalist, "wlan_stalist.asp",
  share.navjwlmac, "wlan_access.asp"
);

var arrMeida = new Array(
  share.navjsMedia, "media.asp",
  share.ftpcmenu, "ftpclient.asp"
);

var arrQos = new Array(
  share.navjsUplink, "upqos.asp",
  share.navjsdownlink, "downqos.asp"
);

var arrVpn = new Array(
  share.navjspptp, "VPN_PPTP.asp",
  share.navjsl2tp, "VPN_L2TP.asp"
);

var arrFilter = new Array(
  share.aclfirewallfirewallsetup, "acl_firewall.asp",
  share.navjsacce, "access.asp",
  share.navjsblockport, "block_port.asp",
  share.navjsdos, "acl_hacker.asp"
);

var arrService = new Array(
  share.navjsvserver, "acl_vServers_mode.asp",
  share.navjsap, "acl_special_mode.asp",
  share.navjsdmzpsetup, "acl_dmz.asp",
  share.sambafileshare, "samba.asp",
  share.navjssms, "sms.asp"
);

var arrRoute = new Array(
  share.navjscurrotb, "rt_table.asp",
  share.navjsstatr, "route_static.asp"
);

var arrSystem = new Array(
  share.navjsdevmana2, "st_device.asp",
  share.navjstimezone, "st_region.asp",
  share.navjssetupinfo, "st_restore.asp",
  share.navjsupgrade, "st_firmware.asp",
  share.navjsrestart, "st_restart.asp",
  share.navjsrestore, "st_factory.asp",
  share.navjspasswdmana, "st_passwd.asp"
);

var arrSystem_ap = new Array(
  share.navjssetupinfo, "st_restore.asp",
  share.navjsupgrade, "st_firmware.asp",
  share.navjsrestart, "st_restart.asp",
  share.navjsrestore, "st_factory.asp",
  share.navjspasswdmana, "st_passwd.asp"
);

var arrStatus_3g = new Array(
  share.navjssysstatus, "index.asp",
  share.navjssysinfo, "sysinfo.asp",
  share.sambafileshare, "browseusb.asp"
);

var arrStatus = new Array(
  share.navjssysstatus, "index.asp",
  share.navjssysinfo, "sysinfo.asp",
  share.sambafileshare, "browseusb.asp"
);

var arrStatus_AP = new Array(
  share.navjssysstatus, "index.asp",
  share.navjssysinfo, "sysinfo.asp",
  share.sambafileshare, "browseusb.asp"
);

var arrDiag = new Array(
  share.navjsping, "ping.htm"
);

var arrWorkMode = new Array(
  share.navjworkmode, "st_workmode.asp"
);

var arrMainmenu_client = new Array(
  share.navjscurstatus, arrStatus,
  share.navjworkmode, arrWorkMode,
  share.navjswanset_wificlient, arrWan_wificlient,
  share.navjsvpn, arrVpn,
  share.lansetlansetup, arrLan,
  share.navjsnetsec, arrFilter,
  share.navjssysserv, arrService,
  share.navjsrutset, arrRoute,
  share.navjsdevmana, arrSystem,
  share.navjslogout, "EXIT"
);

var arrMainmenu_3g = new Array(
  share.navjscurstatus, arrStatus_3g,
  share.navjworkmode, arrWorkMode,
  share.navjswanset_3g, arrWan_3G,
  share.navjsvpn, arrVpn,
  share.lansetlansetup, arrLan,
  share.navjswirless, arrWlan,
  share.navjsnetsec, arrFilter,
  share.navjssysserv, arrService,
  share.navjsrutset, arrRoute,
  share.navjsdevmana, arrSystem,
  share.navjslogout, "EXIT"
);

var arrMainmenu_standard = new Array(
  share.navjscurstatus, arrStatus,
  share.navjworkmode, arrWorkMode,
  share.navjswanset_router, arrWan_standard,
  share.navjsvpn, arrVpn,
  share.lansetlansetup, arrLan,
  share.navjswirless, arrWlan,
  share.navjsnetsec, arrFilter,
  share.navjssysserv, arrService,
  share.navjsrutset, arrRoute,
  share.navjsdevmana, arrSystem,
  share.navjslogout, "EXIT"
);

var arrMainmenu_apclient = new Array(
  share.navjscurstatus, arrStatus,
  share.navjworkmode, arrWorkMode,
  share.navjswanset_wificlient, arrWan_apclient,
  share.navjsvpn, arrVpn,
  share.lansetlansetup, arrLan,
  share.navjswirless, arrWlan,
  share.navjsnetsec, arrFilter,
  share.navjssysserv, arrService,
  share.navjsrutset, arrRoute,
  share.navjsdevmana, arrSystem,
  share.navjslogout, "EXIT"
);

var arrMainmenu_ap = new Array(
  share.navjscurstatus, arrStatus_AP,
  share.navjworkmode, arrWorkMode,
  share.lansetlansetup, arrLan_AP,
  share.navjswirless, arrWlan,
  share.navjsdevmana, arrSystem_ap,
  share.navjslogout, "EXIT"
);

var arrHome = arrStatus;

var cPage = window.location.toString().replace(/.*\//, "");
cPage = cPage.replace(/\?.*/, "");
if (!cPage) {
  cPage = "index.asp";
}

function Capture(obj) {
  document.write(obj);
}

function logout() {
  if (confirm(share.loggmess1)) {
    window.opener = null;
    window.close();
  }
}

function _safeVar(name, fallback) {
  try {
    var val = window[name];
    return typeof val === "undefined" || val === null ? fallback : String(val);
  } catch (e) {
    return fallback;
  }
}

function _escHtml(str) {
  return String(str)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function DisplayMenu(BaseMode) {
  var arrMainmenu;
  if (BaseMode == 1) arrMainmenu = arrMainmenu_standard;
  else if (BaseMode == 2) arrMainmenu = arrMainmenu_ap;
  else if (BaseMode == 3) arrMainmenu = arrMainmenu_client;
  else if (BaseMode == 4) arrMainmenu = arrMainmenu_apclient;
  else arrMainmenu = arrMainmenu_3g;

  var mainCount = arrMainmenu.length / arrdim;
  var curMain = 0;
  var curSub = 0;
  var breakFlag = false;

  if (
    cPage == "wan_3g.asp" || cPage == "WAN_ethernet_static.asp" ||
    cPage == "WAN_ethernet_dynamic.asp" || cPage == "WAN_ethernet_pppoe.asp" ||
    cPage == "Wifi_client_dynamic.asp" || cPage == "Wifi_client_static.asp" ||
    cPage == "ap_client_dynamic.asp" || cPage == "ap_client_static.asp" ||
    cPage == "ap_client_pppoe.asp" || cPage == "Wifi_client_pppoe.asp"
  ) {
    curMain = 2;
    curSub = 0;
  } else if (cPage == "apply.cgi") {
    curMain = 0;
    curSub = 2;
  } else {
    for (var i = 0; i < mainCount; i++) {
      var subArr = arrMainmenu[i * arrdim + 1];
      if (!subArr || subArr == "EXIT") continue;
      var subCount = subArr.length / arrdim;
      for (var j = 0; j < subCount; j++) {
        if (subArr[j * arrdim + 1] == cPage) {
          curMain = i;
          curSub = j;
          breakFlag = true;
          break;
        }
      }
      if (breakFlag) break;
    }
  }

  DisplayTitle();

  var nav = '<nav class="nav-primary" aria-label="Main navigation">';
  for (var mIdx = 0; mIdx < mainCount; mIdx++) {
    var label = arrMainmenu[mIdx * arrdim];
    var target = arrMainmenu[mIdx * arrdim + 1];
    if (mIdx == curMain) {
      nav += '<span class="nav-tab is-active">' + label + "</span>";
    } else if (target == "EXIT") {
      nav += '<button type="button" class="nav-tab nav-exit" onclick="logout()">' + label + "</button>";
    } else {
      nav += '<a class="nav-tab" target="_self" href="' + target[1] + '">' + label + "</a>";
    }
  }
  nav += "</nav>";

  var activeSubArr = arrMainmenu[curMain * arrdim + 1];
  if (activeSubArr && activeSubArr != "EXIT") {
    var activeSubCount = activeSubArr.length / arrdim;
    nav += '<nav class="nav-sub" aria-label="Section navigation">';
    for (var sIdx = 0; sIdx < activeSubCount; sIdx++) {
      var sLabel = activeSubArr[sIdx * arrdim];
      var sHref = activeSubArr[sIdx * arrdim + 1];
      if (sIdx == curSub) {
        nav += '<a class="sub-tab is-active" target="_self" href="' + sHref + '"><span class="sub-dot"></span>' + sLabel + "</a>";
      } else {
        nav += '<a class="sub-tab" target="_self" href="' + sHref + '"><span class="sub-dot"></span>' + sLabel + "</a>";
      }
    }
    nav += "</nav>";
  }

  document.write(nav);
  DisplayHead();
}

function selectlanguage(f) {
  if (!cPage) cPage = "index.asp";
  document.Setup.action.value = "ChangeLanguage";
  document.Setup.submit_button.value = cPage;
  document.Setup.language.value = f;
  document.Setup.submit();
}

function DisplayTitle() {
  var lang = _safeVar("language1", "English");
  var ver = _safeVar("soft_version", "");
  var sele = _safeVar("sele_3g", "");
  var optName = _safeVar("operatorName", "");
  var wanMode = _safeVar("wantype", "");
  var csq = _safeVar("signalstrength", "-1");

  var brandSvg =
    '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#60a5fa" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">' +
    '<path d="M5 12.55a11 11 0 0 1 14.08 0"></path>' +
    '<path d="M8.53 16.11a6 6 0 0 1 6.95 0"></path>' +
    '<line x1="12" y1="20" x2="12.01" y2="20"></line>' +
    '<rect x="2" y="3" width="20" height="4" rx="1"></rect>' +
    "</svg>";

  var m = '<div class="app-shell">';
  m += '<form name="Setup" method="get" action="apply.cgi" style="margin:0">';
  m += '<input type="hidden" name="submit_button">';
  m += '<input type="hidden" name="action">';
  m += '<input type="hidden" name="language">';
  m += '<header class="app-header">';
  m += '  <div class="brand-block">';
  m += '    <div class="brand-icon" aria-hidden="true">' + brandSvg + "</div>";
  m += '    <div class="brand-text">';
  m += '      <span class="brand-title">KuWFi CPE812CAT6</span>';
  m += '      <span class="brand-sub">' + (sele == "5" ? _escHtml((optName || "4G LTE") + (wanMode ? " · " + wanMode : "")) : "CPE Gateway") + "</span>";
  m += "    </div>";
  m += "  </div>";
  m += '  <div class="header-telemetry">';

  if (sele == "5") {
    m += '    <div class="telemetry-pill">';
    m += '      <img id="pic" class="sig-meter-img" alt="Signal">';
    if (optName) m += '      <span class="telemetry-val">' + _escHtml(optName) + "</span>";
    if (wanMode) m += '      <span class="telemetry-label">' + _escHtml(wanMode) + "</span>";
    m += "    </div>";
  }

  m += '    <div class="telemetry-pill">';
  m += '      <span class="telemetry-label">' + share.titlesoftwareversion + ":</span>";
  m += '      <span class="telemetry-val">' + _escHtml(ver || "-") + "</span>";
  m += "    </div>";

  m += '    <div class="lang-switch">';
  m += '      <label for="ch_language">' + share.titlelangchoose + "</label>";
  m += '      <select id="ch_language" name="ch_language" onchange="selectlanguage(this.value)">';
  m += '        <option value="English"' + (lang == "English" ? " selected" : "") + ">" + share.titleenglish + "</option>";
  m += '        <option value="Chinese"' + (lang == "Chinese" ? " selected" : "") + ">" + share.titlezhcn + "</option>";
  m += '        <option value="PtBR"' + (lang == "PtBR" ? " selected" : "") + ">" + share.titleptbr + "</option>";
  m += "      </select>";
  m += "    </div>";
  m += "  </div>";
  m += "</header>";
  m += "</form>";

  document.write(m);

  if (sele == "5") {
    show_sig_pic("pic", csq);
  }
}

function RenderHeadShell(formHtml) {
  window._shellFormOpen = !!formHtml;
  var m = '<main class="app-main">';
  if (formHtml) {
    m += formHtml;
  }
  m += '<table class="layout-shell-table" border="0" cellspacing="0" cellpadding="0">';
  m += '<tr class="layout-shell-row">';
  m += '<td class="layout-content-cell" valign="top">';
  document.write(m);
}

function DisplayHead() {
  RenderHeadShell("<form name='frmSetup' method='post' action='apply.cgi'>");
}

function _helpLine(val) {
  return val ? '<p style="margin:0 0 8px">' + val + "</p>" : "";
}

function DisplayHelp() {
  var m = '</td><td class="layout-help-cell" valign="top">';
  if (cPage == "video.asp") {
    m += '<div class="helpTitle">' + share.videoset + "</div>";
    m += '<div class="helpText"><div id="_Camera_settings"></div></div>';
  } else {
    m += '<div class="helpTitle">' + share.navjshelphelp + "</div>";
    m += '<div class="helpText">';

    if (cPage == "status.asp" || cPage == "index.asp") {
      m += _helpLine(share.navjshelpindex);
    } else if (cPage == "sysinfo.asp") {
      m += _helpLine(share.navjshelpsysinfo1);
      m += _helpLine(share.navjshelpsysinfo2);
      m += _helpLine(share.navjshelpsysinfo3);
      m += _helpLine(share.navjshelpsysinfo4);
      m += _helpLine(share.navjshelpsysinfo5);
    } else if (cPage == "rateinfo.asp") {
      m += _helpLine(share.navjshelprateinfo1);
      m += _helpLine(share.navjshelprateinfo2 + " " + share.navjshelprateinfo3);
    } else if (cPage == "userinfo.asp") {
      m += _helpLine(share.navjshelpuserinfo1);
      m += _helpLine(share.navjshelpuserinfo2);
      m += _helpLine(share.navjshelpuserinfo3);
      m += _helpLine(share.navjshelpuserinfo4);
      m += _helpLine(share.navjshelpuserinfo5);
      m += _helpLine(share.navjshelpuserinfo6);
      m += _helpLine(share.navjshelpuserinfo7);
      m += _helpLine(share.navjshelpuserinfo8);
      m += _helpLine(share.navjshelpuserinfo9);
      m += _helpLine(share.navjshelpuserinfo10);
      m += _helpLine(share.navjshelpuserinfo11);
    } else if (cPage == "sessioninfo.asp") {
      m += _helpLine(share.navjshelpsessioninfo1);
      m += _helpLine(share.navjshelpsessioninfo2);
      m += _helpLine(share.navjshelpsessioninfo3);
    } else if (cPage == "interfaceinfo.asp") {
      m += _helpLine(share.navjshelpinterfaceinfo1);
      m += _helpLine(share.navjshelpinterfaceinfo2);
    } else if (cPage == "natinfo.asp") {
      m += _helpLine(share.navjshelpnatinfo1);
      m += _helpLine(share.navjshelpnatinfo2);
      m += _helpLine(share.navjshelpnatinfo3);
      m += _helpLine(share.navjshelpnatinfo4);
    } else if (cPage == "WAN_ethernet_pppoe.asp" || cPage == "wizard_pppoe.asp") {
      m += _helpLine(share.navjshelpWAN_ethernet_pppoe);
    } else if (cPage == "WAN_ethernet_static.asp") {
      m += _helpLine(share.navjshelpWAN_ethernet_static);
    } else if (cPage == "WAN_ethernet_dynamic.asp" || cPage == "wizard_dhcp.asp") {
      m += _helpLine(share.navjshelpWAN_ethernet_dynamic);
    } else if (cPage == "WAN_monitor.asp") {
      m += _helpLine(share.navjshelpWAN_monitor);
    } else if (cPage == "WAN_ethernet_transbridge.asp") {
      m += _helpLine(share.navjshelpWAN_ethernet_transbridge);
    } else if (cPage == "WAN_mac_clone.asp") {
      m += _helpLine(share.navjshelpWAN_mac_clone);
    } else if (cPage == "ddns.asp") {
      m += _helpLine(share.navjshelpddns);
    } else if (cPage == "LAN_DHCPS.asp") {
      m += _helpLine(share.navjshelpLAN_DHCPS);
    } else if (cPage == "dhcpd.asp") {
      m += _helpLine(share.navjshelpdhcpd);
    } else if (cPage == "port_settings.asp") {
      m += _helpLine(share.navjshelpport_settings1);
      m += _helpLine(share.navjshelpport_settings2);
      m += _helpLine(share.navjshelpport_settings3);
    } else if (cPage == "apply.cgi" || cPage == "browseusb.asp") {
      m += _helpLine(share.navjshelborwsefile);
    } else if (cPage == "st_workmode.asp") {
      m += _helpLine(share.navjshelworkmode);
    } else if (cPage == "wlan_basic.asp") {
      m += _helpLine(share.navjwirelessbase);
    } else if (cPage == "wlan_security.asp") {
      m += _helpLine(share.navjwirelesssecurity);
    } else if (cPage == "wlan_advanced.asp") {
      m += _helpLine(share.navjwirelessadvance);
    } else if (cPage == "wlan_wds.asp") {
      m += _helpLine(share.navjwirelesswds);
    } else if (cPage == "wlan_stalist.asp") {
      m += _helpLine(share.navjwirelessuser);
    } else if (cPage == "wlan_access.asp") {
      m += _helpLine(share.navjwirelessmacaccess);
    } else if (cPage == "samba.asp") {
      m += _helpLine(share.navjsambaaccess);
    } else if (cPage == "wan_3g.asp" || cPage == "wizard_3g.asp") {
      m += _helpLine(share.navjwan3g);
    } else if (cPage == "fluxctrl.asp") {
      m += _helpLine(share.navjflux);
    } else if (cPage == "wan_smart.asp") {
      m += _helpLine(share.smartmodehelp);
    } else if (cPage == "wizard_done.asp") {
      m += _helpLine(share.stmodedone_help);
    } else if (cPage == "ap_client_dynamic.asp" || cPage == "wizard_apclient.asp") {
      m += _helpLine(share.stmodeapclientdhcp_help);
    } else if (cPage == "ap_client_static.asp") {
      m += _helpLine(share.stmodeapclientstatic_help);
    } else if (cPage == "LAN_DHCP_static.asp") {
      m += _helpLine(share.navjshelpLAN_DHCP_static1);
      m += _helpLine(share.navjshelpLAN_DHCP_static2);
      m += _helpLine(share.navjshelpLAN_DHCP_static3);
      m += _helpLine(share.navjshelpLAN_DHCP_static4);
      m += _helpLine(share.navjshelpLAN_DHCP_static5);
      m += _helpLine(share.navjshelpLAN_DHCP_static6);
    } else if (cPage == "LAN_DHCP_clients.asp") {
      m += _helpLine(share.navjshelpLAN_DHCP_clients);
    } else if (cPage == "upqos.asp") {
      m += _helpLine(share.navjshelpupqos);
    } else if (cPage == "downqos.asp") {
      m += _helpLine(share.navjshelpdownqos);
    } else if (cPage == "acl_firewall.asp") {
      m += _helpLine(share.navjshelpacl_firewall);
    } else if (cPage == "acl_site_mode.asp") {
      m += _helpLine(share.navjshelpacl_site_mode);
    } else if (cPage == "acl_mac.asp") {
      m += _helpLine(share.navjshelpacl_mac);
    } else if (cPage == "access.asp") {
      m += _helpLine(share.navjshelpaccess);
    } else if (cPage == "block_port.asp") {
      m += _helpLine(share.navjshelpblock_port);
    } else if (cPage == "acl_hacker.asp") {
      m += _helpLine(share.navjshelpacl_hacker);
    } else if (cPage == "acl_vServers_mode.asp") {
      m += _helpLine(share.navjshelpacl_vServers_mode);
    } else if (cPage == "acl_special_mode.asp") {
      m += _helpLine(share.navjshelpacl_special_mode);
    } else if (cPage == "acl_dmz.asp") {
      m += _helpLine(share.navjshelpacl_dmz);
    } else if (cPage == "rt_table.asp") {
      m += _helpLine(share.navjshelprt_table);
    } else if (cPage == "route_static.asp") {
      m += _helpLine(share.navjshelproute_static);
    } else if (cPage == "st_device.asp") {
      m += _helpLine(share.navjshelpst_device);
    } else if (cPage == "st_region.asp") {
      m += _helpLine(share.navjshelpst_region);
    } else if (cPage == "st_restore.asp") {
      m += _helpLine(share.navjshelpst_restore);
    } else if (cPage == "st_firmware.asp") {
      m += _helpLine(share.navjshelpst_firmware);
    } else if (cPage == "st_restart.asp") {
      m += _helpLine(share.navjshelpst_restart);
    } else if (cPage == "st_factory.asp") {
      m += _helpLine(share.navjshelpst_factory);
    } else if (cPage == "one2onenat.asp") {
      m += _helpLine(share.navjshelpone2onenat);
    } else if (cPage == "st_passwd.asp") {
      m += _helpLine(share.navjshelpst_passwd);
    } else if (cPage == "sms.asp") {
      m += _helpLine(share.navjshelpsms);
    } else if (cPage == "st_at.asp") {
      m += _helpLine(share.navjshelpst_at);
    } else {
      m += _helpLine(share.navjshelpindex);
    }
    m += "</div>";
  }

  m += "</td>";
  document.write(m);
}

function tailCell(text, func, name) {
  var cls = name == "ok_submit" ? "mainbutton btn-primary" : "mainbutton";
  var attrName = name ? ' name="' + _escHtml(name) + '"' : "";
  return '<input class="' + cls + '" type="button" id="submitButton"' + attrName + ' value="' + _escHtml(text) + '" onclick="' + _escHtml(func) + '">';
}

function DisplaySubmit() {
  var m = '<tr><td><hr><div class="action-bar">';
  var __refresh = tailCell(share.sbuttonrefres, "location=cPage");
  var __ok = tailCell(share.sbuttonapply, "submitF(this.form)", "ok_submit");
  var __upgrade = tailCell(share.sbuttonupgrade, "submitF(this.form)", "ok_submit");
  var __reset = tailCell(share.sbuttoncancle, "location=cPage");
  var __clear = tailCell(share.sbuttonclear, "preClear(document.frmSetup)");

  if (
    cPage == "sys_configuration.htm" ||
    cPage == "rt_static.htm" ||
    cPage == "support.htm" ||
    cPage == "sys_restart.htm"
  ) {
    m = "";
  } else if (cPage == "ddns.htm") {
    m += __refresh + __ok + __reset + "</div></td></tr>";
  } else if (
    cPage == "LAN_DHCP_clients.asp" ||
    cPage == "rt_table.asp" ||
    cPage == "index.asp" ||
    cPage == "sysinfo.asp" ||
    cPage == "nat_table.asp"
  ) {
    m += __refresh + "</div></td></tr>";
  } else if (cPage == "status_logs.asp") {
    m += __clear + __refresh + "</div></td></tr>";
  } else if (
    cPage == "st_restore.asp" ||
    cPage == "st_restart.asp" ||
    cPage == "st_factory.asp"
  ) {
    m += __refresh + "</div></td></tr>";
  } else if (
    cPage == "rateinfo.asp" ||
    cPage == "sessioninfo.asp" ||
    cPage == "natinfo.asp" ||
    cPage == "userinfo.asp" ||
    cPage == "interfaceinfo.asp" ||
    cPage == "wlan_stalist.asp"
  ) {
    m += __refresh + "</div></td></tr>";
  } else if (cPage == "st_firmware.asp") {
    m += __upgrade + "</div></td></tr>";
  } else {
    m += __ok + __reset + "</div></td></tr>";
  }

  if (m) {
    document.write(m);
  }
}

function DisplayTail() {
  var m = "</tr></table>";
  if (window._shellFormOpen) {
    m += "</form>";
    window._shellFormOpen = false;
  }
  m += "</main>";
  m += '<footer class="app-footer">' + share.titlefoot + "</footer>";
  m += "</div>";
  document.write(m);
}

function menuFix() {}

function show_sig_pic(obj, j) {
  var k = document.getElementById(obj);
  if (!k) return;
  var csq = parseInt(j, 10);
  var bars = 0;
  if (isNaN(csq) || csq == 99 || csq < 1) bars = 0;
  else if (csq <= 6) bars = 1;
  else if (csq <= 12) bars = 2;
  else if (csq <= 18) bars = 3;
  else if (csq <= 24) bars = 4;
  else bars = 5;

  var activeColor = bars >= 3 ? "#10b981" : bars >= 1 ? "#f59e0b" : "#ef4444";
  var inactiveColor = "#334155";
  var svg = '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="16" viewBox="0 0 24 16">';
  var heights = [4, 7, 10, 13, 15];
  for (var idx = 0; idx < 5; idx++) {
    var h = heights[idx];
    var y = 16 - h;
    var x = idx * 5;
    var fill = idx < bars ? activeColor : inactiveColor;
    svg += '<rect x="' + x + '" y="' + y + '" width="3.5" height="' + h + '" rx="1" fill="' + fill + '"/>';
  }
  svg += "</svg>";
  k.src = "data:image/svg+xml;charset=utf-8," + encodeURIComponent(svg);
}

function show_bat_pic(obj, j) {
  var k = document.getElementById(obj);
  if (!k) return;
  var lvl = parseInt(j, 10);
  if (isNaN(lvl) || lvl < 0) lvl = 0;
  if (lvl > 5) lvl = 5;
  var fill = lvl <= 1 ? "#ef4444" : "#10b981";
  var w = Math.round((lvl / 5) * 16);
  var svg = '<svg xmlns="http://www.w3.org/2000/svg" width="26" height="14" viewBox="0 0 26 14">';
  svg += '<rect x="1" y="2" width="20" height="10" rx="2" fill="none" stroke="#9aa8bd" stroke-width="1.5"/>';
  svg += '<rect x="22" y="4.5" width="2.5" height="5" rx="0.8" fill="#9aa8bd"/>';
  if (w > 0) {
    svg += '<rect x="3" y="4" width="' + w + '" height="6" rx="1" fill="' + fill + '"/>';
  }
  svg += "</svg>";
  k.src = "data:image/svg+xml;charset=utf-8," + encodeURIComponent(svg);
}
