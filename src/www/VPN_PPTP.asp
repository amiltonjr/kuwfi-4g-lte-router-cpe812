<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
addCfg("wb_pptp_auto","pptpAuto","<% nvram_get("vpn_pptp_auto"); %>");
addCfg("wb_pptp_only","pptpOnly","<% nvram_get("vpn_pptp_only"); %>");
addCfg("wb_pptp_enable","pptpEnable","<% nvram_get("vpn_pptp_enable"); %>");
addCfg("vpn_pptp_server","vpnServer","<% nvram_get("vpn_pptp_server"); %>");
addCfg("vpn_pptp_username", "pptpUName", "<% nvram_get("vpn_pptp_username"); %>" );
addCfg("web_vpn_nat_enable","vpn_nat_enable","<% nvram_get("vpn_nat_enable"); %>");
addCfg("vpn_pptp_passwd", "pptpPWD", '<% nvram_get("vpn_pptp_passwd"); %>' );

addCfg("vpnc_auth","pptpAuth","<% nvram_get("vpnc_auth"); %>");
addCfg("vpn_pptp_mppe","pptpEcryption","<% nvram_get("vpn_pptp_mppe"); %>");
addCfg("vpnc_stateful","pptpState","<% nvram_get("vpnc_stateful"); %>");

addCfg("vpn_pptp_mtu","pptpMtu","<% nvram_get("vpn_pptp_mtu"); %>");
addCfg("vpn_pptp_mru","pptpMru","<% nvram_get("vpn_pptp_mru"); %>");

addCfg("vpn_dst_enable","vpn_dst_enable","<% nvram_get("vpn_dst_enable"); %>");
addCfg("vpn_check_mode","vpn_check_mode","<% nvram_get("vpn_check_mode"); %>");
addCfg("vpn_pptp_redial_count","redialCount","<% nvram_get("vpn_pptp_redial_count"); %>");
// addCfg("vpn_pptp_segment","vpn_pptp_segment","<% nvram_get("vpn_pptp_segment"); %>");
// addCfg("vpn_pptp_segment_address","vpn_pptp_segment_address","<% nvram_get("vpn_pptp_segment_address"); %>");
// addCfg("vpn_pptp_segment_netmask","vpn_pptp_segment_netmask","<% nvram_get("vpn_pptp_segment_netmask"); %>");

addCfg("web_vpn_dns_enable","vpn_dns_enable","<% nvram_get("vpn_dns_enable"); %>");
<% runtime_var(); %>

addCfg("vpn_client_ip","vpn_client_ip","<% nvram_get("vpn_client_ip"); %>");

var l2tpenable="<% nvram_get("vpn_l2tp_enable"); %>";

function lanip() {
    var a = lan_ip.split('.');
    document.getElementById("lanip").innerHTML = a[0] + '.' + a[1] + '.' + a[2] + '.';
}

function js(f) {
    var a = lan_ip.split('.');
    a = a[0] + '.' + a[1] + '.' + a[2] + '.';
    var b = document.getElementById("segad").value;
    var c = 256 - document.getElementById("segnm").value;
    var d = parseInt(b / c) * c;
    b = c + d - 1;

    document.getElementById("segrange").innerHTML = a + d + '-' + a + b;
}

function selectMonitor(f) {
    if (typeof(f.vpn_pptp_segment) != "undefined" &&
        typeof(f.vpn_pptp_segment_netmask) != "undefined" &&
        typeof(f.vpn_pptp_segment_address) != "undefined"){
            if (f.wb_pptp_only.checked) {
                    f.vpn_pptp_segment.value = 0;
                    f.vpn_pptp_segment.disabled = true;
                }
                else {
                    f.vpn_pptp_segment.disabled = false;
                }

                var e = Number(f.vpn_pptp_segment.value);
                switch (e) {
                    case 0:
                        f.vpn_pptp_segment_address.disabled = true;
                        f.vpn_pptp_segment_netmask.disabled = true;
                        break;
                    case 1:
                        f.vpn_pptp_segment_address.disabled = false;
                        f.vpn_pptp_segment_netmask.disabled = false;
                        break;
                }
        }

        var c = Number(f.vpn_dst_enable.value);
        switch (c) {
            case 0:
                f.vpn_dst_segment.disabled = true;
                f.vpn_dst_netmask.disabled = true;
                break;
            case 1:
                f.vpn_dst_segment.disabled = false;
                f.vpn_dst_netmask.disabled = false;
                break;
        }
        
    var d = Number(f.vpn_check_mode.value);
    switch (d) {
        case 0:
            f.vpn_check_interval.disabled = true;
            f.vpn_check_number.disabled = true;
            break;
        case 1:
            f.vpn_check_interval.disabled = false;
            f.vpn_check_number.disabled = false;
            break;
    }
}

function submitF(f) {

    var u = cutSpace(f.vpn_pptp_username);

    if (!verifyIP0(f.vpn_client_ip, ' ' + share.vpnclientip)) return;

    if (l2tpenable == "1") {
        alert(share.vpnonlyuseonel2tpenabled);
        return;
    }

    if (u == "") {
        alert(share.wanalerinputusername);
        return;
    }

    if (f.wb_pptp_auto.checked) {
        f.vpn_pptp_auto.value = 1;
    }
    else {
        f.vpn_pptp_auto.value = 0;
    }

    if (f.wb_pptp_only.checked) {
        f.vpn_pptp_only.value = 1;
         if (typeof(f.vpn_pptp_segment) != "undefined" &&
        typeof(f.vpn_pptp_segment_netmask) != "undefined" &&
        typeof(f.vpn_pptp_segment_address) != "undefined"){
            f.vpn_pptp_segment.value = 0;
        }
    }
    else {
        f.vpn_pptp_only.value = 0;
    }

    if (f.wb_pptp_enable.checked) {
        f.vpn_pptp_enable.value = 1;
        f.vpn_type.value = "PPTP";
    }
    else {
        f.vpn_pptp_enable.value = 0;
        f.vpn_type.value = "";
    }

    if (f.web_vpn_nat_enable.checked) {
        f.vpn_nat_enable.value = 1;
    }
    else {
        f.vpn_nat_enable.value = 0;
    }
    if (f.web_vpn_dns_enable.checked) {
        f.vpn_dns_enable.value = 1;
    }
    else {
        f.vpn_dns_enable.value = 0;
    }

    if (!rangeCheck_megs(f.vpn_pptp_mtu, 1000, 1460, share.messinvanum,share.utilsinvalMTU)) {
        return;
    }
    if (!rangeCheck_megs(f.vpn_pptp_mru, 1000, 1460, share.messinvanum,share.utilsinvalMTU)) {
        return;
    }

    f.submit_button.value = "VPN_PPTP";

    f.action.value = "Apply";

    f.submit();
}

function init(f) {
	var mode = <% nvram_get("vpn_dst_enable"); %>;

    if (l2tpenable == "1") {
        f.wb_pptp_enable.disabled = true;
        f.wb_pptp_auto.disabled = true;
        f.wb_pptp_only.disabled = true;
        detect_mask.style.display = "display";
        //alert(share.vpnonlyuseonel2tpenabled);
    } else {
        detect_mask.style.display = "none";
    }

    if (mode == 0) {
        f.vpn_dst_segment.disabled = true;
        f.vpn_dst_netmask.disabled = true;
    }
    else {
        f.vpn_dst_segment.disabled = false;
        f.vpn_dst_netmask.disabled = false;
    }
	
	mode = <% nvram_get("vpn_check_mode"); %>;
    if (mode == 0) {
        f.vpn_check_interval.disabled = true;
        f.vpn_check_number.disabled = true;
    }
    else {
        f.vpn_check_interval.disabled = false;
        f.vpn_check_number.disabled = false;
    }
	
     if (typeof(f.vpn_pptp_segment) != "undefined" &&
        typeof(f.vpn_pptp_segment_netmask) != "undefined" &&
        typeof(f.vpn_pptp_segment_address) != "undefined"){
            mode = <% nvram_get("vpn_pptp_segment"); %>;
            if (mode == 0) {
                f.vpn_pptp_segment_address.disabled = true;
                f.vpn_pptp_segment_netmask.disabled = true;
            }
            else {
                f.vpn_pptp_segment_address.disabled = false;
                f.vpn_pptp_segment_netmask.disabled = false;
            }
    }

	
	f.reset();
	cfg2Form(f);
    if(typeof(f.vpn_pptp_segment) != "undefined"){
        lanip();
        js();
    }
}

</SCRIPT>
</head>
<body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=vpn_pptp_auto>
<input type=hidden name=vpn_pptp_only>
<input type=hidden name=vpn_type>
<input type=hidden name=vpn_pptp_enable>
<input type=hidden name=vpn_nat_enable>
<input type=hidden name=vpn_dns_enable>
<input type=hidden name=action value="Apply">
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TR><TD class=textCell><script type="text/javascript">Capture(vpn.pptp.enable)</script>
<TD class=textCell><input type=checkbox name="wb_pptp_enable">
    <span id="detect_mask" style="display: inline-block;">
<script>
var vpn_check_tpl = '<span class="sync-remind"><a href="VPN_L2TP.asp">' + share.vpnonlyuseonel2tpenabled + '</a></span>';
Capture(vpn_check_tpl);</script>
<TR><TD class=textCell><script type="text/javascript">Capture(vpn.pptp.auto)</script>
<TD class=textCell><input type=checkbox name="wb_pptp_auto">
<TR><TD class=textCell><script type="text/javascript">Capture(vpn.pptp.only)</script>
<TD class=textCell><input type=checkbox name="wb_pptp_only" onchange=selectMonitor(document.frmSetup)><lable><script type="text/javascript">Capture(vpn.pptp.onlyintro)</script></lable>

<tr class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.pptpserver)</script><TD><input name=vpn_pptp_server size=25 maxlength=64>
<tr class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.pptpusername)</script><TD><input name=vpn_pptp_username size=25 maxlength=64>
<TR class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.pptppasswd)</script>
<TD><input type=text name=vpn_pptp_passwd size=25 maxlength=64>
<!--<TR class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.pptpencrypt)</script><TD>
<input type=radio name=vpn_pptp_mppe value="0" checked><script type="text/javascript">Capture(vpn.pptp.mppe0)</script>
<input type=radio name=vpn_pptp_mppe value="1"><script type="text/javascript">Capture(vpn.pptp.mppe1)</script>
<input type=radio name=vpn_pptp_mppe value="2"><script type="text/javascript">Capture(vpn.pptp.mppe2)</script>-->

<tr class="textCell"><td><script type="text/javascript">Capture(vpn.pptp.auth)</script></td>
<td>
<input type="radio" name="vpnc_auth" value="0">Auto
<input type="radio" name="vpnc_auth" value="1">MS-CHAPv2
<input type="radio" name="vpnc_auth" value="2">CHAP
<input type="radio" name="vpnc_auth" value="3">PAP
</td></tr>
<tr class="textCell"><td><script type="text/javascript">Capture(vpn.pptp.mppe)</script></td>
<td>
<input type="radio" name="vpn_pptp_mppe" value="0">Auto
<input type="radio" name="vpn_pptp_mppe" value="1">MPPE-128
<input type="radio" name="vpn_pptp_mppe" value="2">MPPE-40
<input type="radio" name="vpn_pptp_mppe" value="3"><script type="text/javascript">Capture(vpn.pptp.mppe3)</script>
</td></tr>

<tr class="textCell"><td><script type="text/javascript">Capture(vpn.pptp.stateful)</script></td>
<td>
<input type="radio" name="vpnc_stateful" value="0"><script type="text/javascript">Capture(vpn.pptp.stateful0)</script>
<input type="radio" name="vpnc_stateful" value="1"><script type="text/javascript">Capture(vpn.pptp.stateful1)</script>
</td></tr>

<tr class="textCell"><td>MTU</td><td><input type="text" name="vpn_pptp_mtu" size="15" maxlength="4">&nbsp;[1000 - 1460]
</td></tr>
<tr class="textCell"><td>MRU</td><td><input type="text" name="vpn_pptp_mru" size="15" maxlength="4">&nbsp;[1000 - 1460]
</td></tr>

<TR class=textCell style="display: none;">
    <TD><script type="text/javascript">Capture(share.vpnclientip)</script></TD>
    <TD><input type=text name=vpn_client_ip size=25 maxlength=15 value=<% nvram_get("vpn_client_ip"); %>></TD>
</TR>
<tr class="textCell">
    <td><script type="text/javascript">Capture(vpn.common.redialcount)</script></td>
    <td><input type="text" name="vpn_pptp_redial_count" size="25" maxlength="15">
    <span><script>Capture(vpn.common.redialcountnote)</script></span>
</td></tr>

<TR class=textCell><TD width=150><script type="text/javascript">Capture(vpn.pptp.dstenable)</script><TD><select name=vpn_dst_enable onchange=selectMonitor(document.frmSetup)>
<option value=0><script type="text/javascript">Capture(share.disable)</script></option>
<option value=1><script type="text/javascript">Capture(share.enable)</script></option>
<TR class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.dstsegment)</script><TD><input type=text name=vpn_dst_segment size=25 maxlength=15 value=<% nvram_get("vpn_dst_segment"); %>>
<TR class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.dstnetmask)</script><TD><input type=text name=vpn_dst_netmask size=25 maxlength=15 value=<% nvram_get("vpn_dst_netmask"); %>>

<TR class=textCell><TD width=150><script type="text/javascript">Capture(share.wanmonitordisconcheck)</script><TD><select name=vpn_check_mode onchange=selectMonitor(document.frmSetup)>
<option value=0><script type="text/javascript">Capture(share.disable)</script></option>
<option value=1><script type="text/javascript">Capture(share.enable)</script></option>
<TR class=textCell><TD><script type="text/javascript">Capture(share.wanmonitortimeinterval)</script><TD><input type=text name=vpn_check_interval size=25 maxlength=3 value=<% nvram_get("vpn_check_interval"); %>>&nbsp;<script type="text/javascript">Capture(share.seconds)</script>
<TR class=textCell><TD><script type="text/javascript">Capture(share.wanmonitorretrytime)</script><TD><input type=text name=vpn_check_number size=25 maxlength=3 value=<% nvram_get("vpn_check_number"); %>>&nbsp;<script type="text/javascript">Capture(share.wanmonitortimes)</script>
<!--<TR class=textCell><TD width=150><script type="text/javascript">Capture(vpn.pptp.segment)</script><TD><select name=vpn_pptp_segment onchange=selectMonitor(document.frmSetup)>
<option value=0><script type="text/javascript">Capture(share.disable)</script></option>
<option value=1><script type="text/javascript">Capture(share.enable)</script></option>
<TR class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.segment_address)</script><TD><lable id=lanip></lable><input type=text id=segad name=vpn_pptp_segment_address size=3 maxlength=15 value=<% nvram_get("vpn_pptp_segment_address"); %>  onchange=js()>
<TR class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.segment_netmask)</script><TD>255.255.255.<select id=segnm name=vpn_pptp_segment_netmask value=<% nvram_get("vpn_pptp_segment_netmask"); %>  onchange=js()>
<option value=128>128</option>
<option value=192>192</option>
<option value=224>224</option>
<option value=240>240</option>
<option value=248>248</option>
<option value=252>252</option>
<option value=254>254</option>
<option value=255>255</option>
<TR class=textCell><TD><script type="text/javascript">Capture(vpn.pptp.segment_range)</script><TD><lable id=segrange></lable>-->
<TR><TD class=textCell><script type="text/javascript">Capture(share.vpnnat)</script>
<TD class=textCell><input type=checkbox name="web_vpn_nat_enable"> 
<TR><TD class=textCell>VPN DNS
<TD class=textCell><input type=checkbox name="web_vpn_dns_enable"> 
</TABLE>
</td>
</tr>
<SCRIPT>
DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script> 
</BODY></HTML>
