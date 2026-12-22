<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

router_mode = "<% nvram_get("router_mode"); %>";
if ( router_mode == "0" ) 
	naten = 1;
else
	naten = 0;
 
addCfg("natEn", "natEn", naten );
addCfg("upnpEn", "UPnPEnable", "<% nvram_get("upnp_enable"); %>" );
addCfg("igmpEn", "IGMPEnable", "<% nvram_get("igmp_enable"); %>" );
addCfg("usbmodemEn", "usbmodemEn", "<% nvram_get("usbmode_enable"); %>" );
addCfg("remote_management","RemoteManagement","<% nvram_get("remote_management"); %>");
addCfg("http_wanport", "RemotePort", "<% nvram_get("http_wanport"); %>");
addCfg("reboot_mins", "reboot_mins", "<% nvram_get("reboot_mins"); %>");
//addCfg("router_mode", "workMode", <% nvram_get("router_mode"); %>);
addCfg("rtelnetd", "remote telnetd", <% nvram_get("remote_telnet_enable"); %>);
addCfg("sshdEnable", "sshd enable", <% nvram_get("sshd_enable"); %>);
addCfg("sshd_port", "sshd port", <% nvram_get("sshd_port"); %>);
 //addCfg("ltelnetd", "local telnetd", <% nvram_get("local_telnet_enable"); %>);
addCfg("syslogd", "system log", "<% nvram_get("syslogd_enable"); %>");
addCfg("wb_Check_3G_Module_Enable", "Check_3G_Module_Enable", "<% nvram_get("Check_3G_Module_Enable"); %>");
addCfg("sc_internel3GEn", "internel3GEn", "<% nvram_get("internel3GEn"); %>" );

var lan_ip="<% nvram_get("lan_ipaddr"); %>";
var lan_netmask = "<% nvram_get("lan_netmask"); %>";
var langchoose="<% nvram_get("language"); %>";
var netip=lan_ip.split(".");
var soft_version="<% nvram_get("software_version");%>";
var language1="<% nvram_get("language");%>"
var sele_3g="<% nvram_get("wan_proto");%>";
var signalstrength="<% nvram_get("current_3g_csq");%>";
var wantype ="<% nvram_get("current_3g_type ");%>";
var operatorName="<% nvram_get("current_3g_opt");%>";

function a1() {
    document.Setup.action.value = "ChangeLanguage";
    document.Setup.submit_button.value = "st_device";
    document.Setup.language.value = "English";
    document.Setup.submit();
}
function a2() {
    document.Setup.submit_button.value = "st_device";
    document.Setup.action.value = "ChangeLanguage";
    document.Setup.language.value = "Chinese";
    document.Setup.submit();
}

function a3() {
    document.Setup.submit_button.value = "st_device";
    document.Setup.action.value = "ChangeLanguage";
    document.Setup.language.value = "PtBR";
    document.Setup.submit();
}

function DisplayHead() {
    RenderHeadShell("<form name='frmSetup' method='post' action='apply.cgi'>");
}

function init(f){
	var en=<% nvram_get("remote_management"); %>;
    cfg2Form(f);
    if (en == 0)
        f.http_wanport.disabled = true;
    else if (en == 1)
        f.http_wanport.disabled = false;

    menuFix();
    if (sele_3g == "5")
        show_sig_pic("pic", signalstrength);
}

function submitF(f) {
    if (!rangeCheck(f.http_wanport, 1025, 65535, share.stdevicealerinvaliport)) return;
    if (!rangeCheck(f.sshd_port, 22, 65535, share.stdevicealerinvaliport)) return;

    if (f.upnpEn.checked)
        f.upnp_enable.value = 1;
    else
        f.upnp_enable.value = 0;

    if (f.rtelnetd.checked)
        f.remote_telnet_enable.value = 1;
    else
        f.remote_telnet_enable.value = 0;

    if(f.sshdEnable.checked)
        f.sshd_enable.value = 1;
    else
        f.sshd_enable.value = 0;

    if (f.syslogd.checked)
        f.syslogd_enable.value = 1;
    else
        f.syslogd_enable.value = 0;

    if (f.wb_Check_3G_Module_Enable.checked)
        f.Check_3G_Module_Enable.value = 1;
    else
        f.Check_3G_Module_Enable.value = 0;

    if (f.natEn.checked)
	f.router_mode.value = 0;
    else
	f.router_mode.value = 1;

	if ( f.sc_internel3GEn.checked )
		f.internel3GEn.value = 1;
	else
	{
		f.internel3GEn.value = 0;
		f.Check_3G_Module_Enable.value = 0;
	}
    f.submit_button.value = "st_device";

    f.action.value = "Apply";

    f.submit();
}

function chckLocalTelnet(f) {
}

function EnPort(f) {
    if (f.remote_management[0].checked == true)
        f.http_wanport.disabled = true;
    else
        f.http_wanport.disabled = false;
}


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=igmp_enable value="">
<input type=hidden name=upnp_enable value="">
<input type=hidden name=remote_telnet_enable value="">
<input type=hidden name=sshd_enable value="">
<input type=hidden name=syslogd_enable value="">
<input type=hidden name=router_mode>
<!--<input type=hidden name=local_telnet_enable value="">
<input type=hidden name=telnet_start_ipaddr value="">
<input type=hidden name=telnet_end_ipaddr value="">-->
<input type=hidden name=fastnat_enable value="">
<input type=hidden name=internel3GEn value="">
<input type=hidden name=submit_button value="">
<input type=hidden name=Check_3G_Module_Enable>
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<tr>
<td valign=top>
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY>
<TR>
<TD class=titleCell colspan=2><font color=blue><B><script type="text/javascript">Capture(share.stdevicedevfunc)</script></B></TD>
</TR>
<TR>
	<TD width=50 class=textCell>&nbsp;&nbsp;<INPUT type=checkbox name=natEn></TD>
	<TD width=428 class=textCell><script type="text/javascript">Capture(share.stdeviceennat)</script>
        <font color=red><script>Capture(share.stdeviceennatnote)</script>
	</TD>
	</TR>
<TD width=50 class=textCell>&nbsp;&nbsp;<INPUT type=checkbox name=upnpEn></TD>
<TD width=540 class=textCell><script type="text/javascript">Capture(share.stdeviceenupnp)</script></TD>
</TR>
<TR>
    <TD width=50 class=textCell>&nbsp;&nbsp;<input type=checkbox name=sc_internel3GEn>
 	<TD class=textCell><b><script type="text/javascript">Capture(share.enable)</script> </b><script type="text/javascript">Capture(share.stdeviceinternal3g)</script>
<font color=red><script>Capture(share.stdeviceennatnote)</script></font>
<TR>
<TR><TD class=noteCell colspan=2>
</TR>
</TBODY></TABLE>
<hr>
<TABLE width=100% border=0 cellPadding=2 cellSpacing=0>
<TBODY>
<TR>

<TR>
<TD class=titleCell colspan=2><font color=blue><B><script type="text/javascript">Capture(share.stdeviceremotemana)</script></B></TD>
</TR>
<TR>
<TD width=50 class=textCell>&nbsp;&nbsp;<input type=radio name=remote_management value=0 onclick=EnPort(this.form)></TD>
<TD width=540 class=textCell><b><script type="text/javascript">Capture(share.disable)</script></b></TD>
</TR>
<TR>
<TD width=50 class=textCell>&nbsp;&nbsp;<input type=radio name=remote_management value=1 onclick=EnPort(this.form)>
<TD class=textCell><b><script type="text/javascript">Capture(share.enable)</script></b> <script type="text/javascript">Capture(share.stdevicethroughwanremotemana)</script>
<TR>
<TD width=50 class=textCell>&nbsp;&nbsp;
<TD class=textCell><script type="text/javascript">Capture(share.stdeviceremotemanaport)</script>(1025~65535):
<input name=http_wanport size=10 maxlength=5 onchange=PortCheck2(this)>
<TR>
<TD width=50 class=textCell>&nbsp;&nbsp;<input type=checkbox name=rtelnetd value=0>
<TD class=textCell><b><script type="text/javascript">Capture(share.enable)</script> </b><script type="text/javascript">Capture(share.stdevicetelnetremote)</script>
<tr>
    <td width="50" class="textCell">&nbsp;&nbsp;<input type="checkbox" name="sshdEnable" value="0">
    </td><td class="textCell"><b><script type="text/javascript">Capture(share.enable)</script></b>&nbsp;SSHD&nbsp;&nbsp;
    <script>Capture(share.port);</script>:
    <input type="text" name="sshd_port" size="5" value="22">
</td></tr>
<tr><TD class=textCell colspan=2><BR><script type="text/javascript">Capture(share.stdevicemess1)</script>&nbsp;http://WAN IP:8080
<TR><TD class=textCell colspan=2><hr>

<TR>
<TD class=titleCell colspan=2><font color=blue><B><script type="text/javascript">Capture(share.stdevicesyslogd)</script></B></TD>
</TR>
<TR>
<TD width=50 class=textCell>&nbsp;&nbsp;<input type=checkbox name=syslogd value=0>
<TD class=textCell><b><script type="text/javascript">Capture(share.enable)</script> </b><script type="text/javascript">Capture(share.stdevicesyslogd)</script>
<TR>
<TD class=textCell colspan=2><hr>

<TR>
<TD width=50 class=textCell>&nbsp;&nbsp;<input type=checkbox name=wb_Check_3G_Module_Enable value=1>
<TD class=textCell><b><script type="text/javascript">Capture(share.enable)</script> </b><script type="text/javascript">Capture(share.stdevicecheckusb)</script>

<TR>
<TD class=textCell><script type="text/javascript">Capture(share.rebootmins)</script>:
<TD  class=textCell><input name=reboot_mins size=10 maxlength=5> &nbsp;<script type="text/javascript">Capture(share.rebootmins1)</script>
<TR>
<TD class=noteCell colspan=2>&nbsp;</TD>

</TR>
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
