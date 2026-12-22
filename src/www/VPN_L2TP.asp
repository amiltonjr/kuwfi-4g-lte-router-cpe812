<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
addCfg("wb_l2tp_auto","l2tpAuto","<% nvram_get("vpn_l2tp_auto"); %>");
addCfg("wb_l2tp_only","l2tpOnly","<% nvram_get("vpn_l2tp_only"); %>");
addCfg("wb_l2tp_enable","l2tpEnable","<% nvram_get("vpn_l2tp_enable"); %>");
addCfg("vpn_l2tp_server","vpnServer","<% nvram_get("vpn_l2tp_server"); %>");
addCfg("vpn_l2tp_username", "l2tpUName", "<% nvram_get("vpn_l2tp_username"); %>" );
addCfg("vpn_l2tp_passwd", "l2tpPWD", "<% nvram_get("vpn_l2tp_passwd"); %>" );
addCfg("vpn_l2tp_auth","pptpAuth","<% nvram_get("vpn_l2tp_auth"); %>");
addCfg("vpn_l2tp_mppe","pptpEcryption","<% nvram_get("vpn_l2tp_mppe"); %>");
addCfg("vpn_l2tp_stateful","pptpState","<% nvram_get("vpn_l2tp_stateful"); %>");
addCfg("vpn_l2tp_redial_count","redialCount",'<% nvram_get("vpn_l2tp_redial_count"); %>');
addCfg("vpn_dst_enable","vpn_dst_enable","<% nvram_get("vpn_dst_enable"); %>");

addCfg("vpn_l2tp_mtu","l2tpMtu","<% nvram_get("vpn_l2tp_mtu"); %>");
addCfg("vpn_l2tp_mru","l2tpMru","<% nvram_get("vpn_l2tp_mru"); %>");

addCfg("vpn_check_mode","vpn_check_mode","<% nvram_get("vpn_check_mode"); %>");
addCfg("web_vpn_nat_enable","vpn_nat_enable","<% nvram_get("vpn_nat_enable"); %>");
addCfg("web_vpn_dns_enable","vpn_dns_enable","<% nvram_get("vpn_dns_enable"); %>");
<% runtime_var(); %>

var pptpenable="<% nvram_get("vpn_pptp_enable"); %>";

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
    var u = cutSpace(f.vpn_l2tp_username);

    if (pptpenable == "1") {
        alert(share.vpnonlyuseonepptpenabled);
        return;
    }

    if (u == "") {
        alert(share.wanalerinputusername);
        return;
    }

    if (f.wb_l2tp_auto.checked) {
        f.vpn_l2tp_auto.value = 1;
    }
    else {
        f.vpn_l2tp_auto.value = 0;
    }

    if (f.wb_l2tp_only.checked) {
        f.vpn_l2tp_only.value = 1;        
    }
    else {
        f.vpn_l2tp_only.value = 0;
    }
    if (f.wb_l2tp_enable.checked) {
        f.vpn_l2tp_enable.value = 1;
        f.vpn_type.value = "L2TP";
    }
    else {
        f.vpn_l2tp_enable.value = 0;
        //f.vpn_type.value="";
    }

    if (f.web_vpn_nat_enable.checked) {
        f.vpn_nat_enable.value = 1;
    }
    else {
        f.vpn_nat_enable.value = 0;
    }

	if (f.web_vpn_dns_enable.checked)
	{
		f.vpn_dns_enable.value=1;
	}
	else
	{
		f.vpn_dns_enable.value=0;
	}

    if (!rangeCheck_megs(f.vpn_l2tp_mtu, 1000, 1460, share.messinvanum,share.utilsinvalMTU)) {
        return;
    }
    if (!rangeCheck_megs(f.vpn_l2tp_mru, 1000, 1460, share.messinvanum,share.utilsinvalMTU)) {
        return;
    }

    f.submit_button.value = "VPN_L2TP";

    f.action.value = "Apply";

    f.submit();
}

function init(f) {
	var mode = <% nvram_get("vpn_dst_enable"); %>;

    if (pptpenable == "1") {
        f.wb_l2tp_enable.disabled = true;
        f.wb_l2tp_auto.disabled = true;
		f.wb_l2tp_only.disabled = true;
        detect_mask.style.display = "display";
		// alert(share.vpnonlyuseonepptpenabled);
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
	
	f.reset();
	cfg2Form(f);
}

</SCRIPT>
</head>
<body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=vpn_l2tp_auto>
<input type=hidden name=vpn_l2tp_only>
<input type=hidden name=vpn_type>
<input type=hidden name=vpn_l2tp_enable>
<input type=hidden name=vpn_nat_enable>
<input type=hidden name=vpn_dns_enable>
<input type=hidden name=action value="Apply">
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TR><TD class=textCell><script type="text/javascript">Capture(vpn.l2tp.enable)</script>
<TD class=textCell><input type=checkbox name="wb_l2tp_enable">
<span id="detect_mask" style="display: inline-block;">
<script>
var vpn_check_tpl = '<span class="sync-remind"><a href="VPN_PPTP.asp">' + share.vpnonlyuseonepptpenabled + '</a></span>';
Capture(vpn_check_tpl);</script>
<TR><TD class=textCell><script type="text/javascript">Capture(vpn.l2tp.auto)</script>
<TD class=textCell><input type=checkbox name="wb_l2tp_auto">
<TR><TD class=textCell><script type="text/javascript">Capture(vpn.l2tp.only)</script>
<TD class=textCell><input type=checkbox name="wb_l2tp_only" onchange=selectMonitor(document.frmSetup)><lable><script type="text/javascript">Capture(vpn.l2tp.onlyintro)</script></lable>

<tr class=textCell><TD><script type="text/javascript">Capture(vpn.l2tp.l2tpserver)</script><TD><input name=vpn_l2tp_server size=25 maxlength=64>
<tr class=textCell><TD><script type="text/javascript">Capture(vpn.l2tp.l2tpusername)</script><TD><input name=vpn_l2tp_username size=25 maxlength=64>
<TR class=textCell><TD><script type="text/javascript">Capture(vpn.l2tp.l2tppasswd)</script>
<TD><input type=text name=vpn_l2tp_passwd size=25 maxlength=64>

<tr class="textCell"><td><script type="text/javascript">Capture(vpn.pptp.auth)</script></td>
<td>
<input type="radio" name="vpn_l2tp_auth" value="0">Auto
<input type="radio" name="vpn_l2tp_auth" value="1">MS-CHAPv2
<input type="radio" name="vpn_l2tp_auth" value="2">CHAP
<input type="radio" name="vpn_l2tp_auth" value="3">PAP
</td></tr>
<tr class="textCell"><td><script type="text/javascript">Capture(vpn.pptp.mppe)</script></td>
<td>
<input type="radio" name="vpn_l2tp_mppe" value="0">Auto
<input type="radio" name="vpn_l2tp_mppe" value="1">MPPE-128
<input type="radio" name="vpn_l2tp_mppe" value="2">MPPE-40
<input type="radio" name="vpn_l2tp_mppe" value="3"><script type="text/javascript">Capture(vpn.pptp.mppe3)</script>
</td></tr>

<tr class="textCell"><td><script type="text/javascript">Capture(vpn.pptp.stateful)</script></td>
<td>
<input type="radio" name="vpn_l2tp_stateful" value="0"><script type="text/javascript">Capture(vpn.pptp.stateful0)</script>
<input type="radio" name="vpn_l2tp_stateful" value="1"><script type="text/javascript">Capture(vpn.pptp.stateful1)</script>
</td></tr>
<tr class="textCell"><td>MTU</td><td><input type="text" name="vpn_l2tp_mtu" size="15" maxlength="4">&nbsp;[1000 - 1460]</td></tr>
<tr class="textCell"><td>MRU</td><td><input type="text" name="vpn_l2tp_mru" size="15" maxlength="4">&nbsp;[1000 - 1460]</td></tr>
<tr class="textCell">
<td><script type="text/javascript">Capture(vpn.common.redialcount)</script></td>
<td><input type="text" name="vpn_l2tp_redial_count" placeholder="0 - 100" size="25" maxlength="15">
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
