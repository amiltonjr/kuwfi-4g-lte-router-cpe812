<HTML>
<HEAD>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT>

addCfg("splash_enable_check", "SplashEn", "<% nvram_get("splash_enable"); %>" );
addCfg("splash_mode", "splash_mode", "<% nvram_get("splash_mode"); %>" );
addCfg("splash_token", "splash_token", "<% nvram_get("splash_token"); %>" );
addCfg("splash_webserver_name", "splash_webserver_name", "<% nvram_get("splash_webserver_name"); %>" );
//addCfg("splash_webserver_port", "splash_webserver_port", "<% nvram_get("splash_webserver_port"); %>" );
addCfg("splash_maxUsers", "splash_maxUsers", "<% nvram_get("splash_maxUsers"); %>" );
addCfg("splash_force_timeout", "splash_force_timeout", "<% nvram_get("splash_force_timeout"); %>" );
addCfg("splash_idle", "splash_idle", "<% nvram_get("splash_idle"); %>" );
addCfg("splash_white_list", "splash_white_list", "<% nvram_get("splash_white_list"); %>" );
addCfg("wifidog_white_list", "wifidog_white_list", "<% nvram_get("wifidog_white_list"); %>" );

addCfg("splash_white_mac_list", "splash_white_mac_list", "<% nvram_get("splash_white_mac_list"); %>" );

addCfg("splash_url", "splash_url", "<% nvram_get("splash_url"); %>" );
addCfg("wifidog_url", "wifidog_url", "<% nvram_get("wifidog_url"); %>" );
addCfg("splash_url_ssl_web", "splash_url_ssl", "<% nvram_get("splash_url_ssl"); %>" );
addCfg("ph7_path", "ph7_path", "<% nvram_get("ph7_path"); %>" );
addCfg("wb_ph7_enable", "ph7_enable", "<% nvram_get("ph7_enable"); %>" );
addCfg("splash_auth_page_mode_web","splash_auth_page_mode",  "<% nvram_get("splash_auth_page_mode"); %>" );

addCfg("splash_trust_ethernet_check","splash_trust_ethernet",  "<% nvram_get("splash_trust_ethernet"); %>" );


<% runtime_var(); %>

var ph7_port = "<% nvram_get("ph7_port"); %>" ;
var splash_url = "<% nvram_get("splash_url"); %>";
var func_enable= "<% nvram_get("splash_enable"); %>";	

function submitF(f)
{ 
	
	if ( f.splash_enable_check.checked == true )
		f.splash_enable.value = "1";
	else
		f.splash_enable.value = "0";

	if ( f.splash_url_ssl_web.checked == true )
		f.splash_url_ssl.value = "1";
	else
		f.splash_url_ssl.value = "0";

	if ( f.wb_ph7_enable.checked == true )
		f.ph7_enable.value = "1";
	else
		f.ph7_enable.value = "0";

	if ( f.splash_auth_page_mode_web.checked==true )
		f.splash_auth_page_mode.value = 1;
	else
		f.splash_auth_page_mode.value = 0;

	if ( f.splash_trust_ethernet_check.checked==true )
		f.splash_trust_ethernet.value = 1;
	else
		f.splash_trust_ethernet.value = 0;

	
	f.submit_button.value = "wifidog";
	
	f.action.value = "Apply";

  	f.submit();
}

function enable_ph7(f)
{
	if ( f.wb_ph7_enable.checked == true )
	{
		f.splash_url.value = "http://" + lan_ip + ":" + ph7_port + "/index.php";
		//f.splash_url.disabled = true;
		ShowDocumentId( "splash_phppath" );
	}
	else
	{
		f.splash_url.value = splash_url ;
		//f.splash_url.disabled = false;
		HiddenDocumentId( "splash_phppath" );
	}
}

function checkval(f)
{
	if ( f.splash_mode[0].checked == true )
	{
		
		HiddenDocumentId( "splash_name" );
		//HiddenDocumentId( "splash_port" );
		HiddenDocumentId( "wifidog_url" );
		HiddenDocumentId( "wifidog_whitelist" );
		HiddenDocumentId( "splash_urlssl" );

		ShowDocumentId( "splash_url" );
		ShowDocumentId( "splash_whitelist" );
		ShowDocumentId( "splash_phpserver" );
		ShowDocumentId( "splash_auth_page_mode" );
	}
	else
	{
		ShowDocumentId( "splash_name" );
		//ShowDocumentId( "splash_port" );
		ShowDocumentId( "splash_urlssl" );
		ShowDocumentId( "wifidog_url" );
		ShowDocumentId( "wifidog_whitelist" );

		HiddenDocumentId( "splash_url" );
		HiddenDocumentId( "splash_whitelist" );
		HiddenDocumentId( "splash_phpserver" );
		HiddenDocumentId( "splash_auth_page_mode" );
		
	}

	enable_ph7(f);

	if ( f.splash_mode[1].checked == true )
	{
		f.splash_url.disabled = false;
		f.splash_url.value = splash_url ;
		HiddenDocumentId( "splash_phppath" );
	}
}


function init(f)
{
	cfg2Form(f);
	checkval(f);
	
}

function enable_all(f)
{
	if (f.splash_enable_check.checked)
		ShowDocumentId( "allsettings" );
		
	else
		HiddenDocumentId( "allsettings" );
}

</SCRIPT></head><body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=splash_enable>
<input type=hidden name=splash_url_ssl>
<input type=hidden name=ph7_enable>
<input type=hidden name=splash_auth_page_mode>
<input type=hidden name=splash_trust_ethernet>
<input type=hidden name=action value="Apply">
<table width="100%"  border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD class=titleCell colspan=2><B><script type="text/javascript">Capture(share.splashname)</script></B>
<TR class=textCell><TD width=147><script type="text/javascript">Capture(share.splashname)</script><TD><INPUT name=splash_enable_check type=checkbox onclick=enable_all(this.form)>&nbsp;<script type="text/javascript">Capture(share.enable)</script>
<TR ><td colspan=2 valign=top>
<script>
if ( func_enable =="1" ) 
	document.write( "<table id=allsettings cellSpacing=0 cellPadding=2 border=0 width=100%>" );
else
	document.write( "<table id=allsettings cellSpacing=0 cellPadding=2 border=0 width=100% style='display:none'>" );
</script>
<TR><td width=145><script type="text/javascript">Capture(share.splashmode)</script></td>
<td>
<input type=radio name=splash_mode value=0 onclick=checkval(this.form)>&nbsp;<script type="text/javascript">Capture(share.splashmodelocal)</script>
<input type=radio name=splash_mode value=1 onclick=checkval(this.form)>&nbsp;<script type="text/javascript">Capture(share.splashmoderemote)</script>
</td>
</tr>

<TR id=splash_phpserver><TD><script type="text/javascript">Capture(share.splashlocalphpserver)</script><TD><input type=checkbox name=wb_ph7_enable onclick=enable_ph7(this.form)>&nbsp;<script type="text/javascript">Capture(share.enable)</script>
<TR id=splash_phppath><TD><script type="text/javascript">Capture(share.splashlocalphppath)</script><TD><input name=ph7_path size=40 maxlength=80>

<TR id=splash_id><TD><script type="text/javascript">Capture(share.splashgatewayid)</script><TD><input name=splash_token  size=40 maxlength=256>
<TR id=splash_name><TD><script type="text/javascript">Capture(share.splashgatewayname)</script><TD><input name=splash_webserver_name size=40 maxlength=40>
<!--<TR id=splash_port><TD><script type="text/javascript">Capture(share.splashport)</script><TD><input name=splash_webserver_port size=10 maxlength=5>-->
<TR id=splash_maxclients><TD><script type="text/javascript">Capture(share.splashmaxclients)</script><TD><input name=splash_maxUsers size=10 maxlength=3>
<TR id=splash_timeout><TD><script type="text/javascript">Capture(share.splashforcetimeout)</script><TD><input name=splash_force_timeout size=10 maxlength=4>
<TR id=splash_idle><TD><script type="text/javascript">Capture(share.splashidle)</script><TD><input name=splash_idle size=10 maxlength=4>
<TR class=textCell><TD><script type="text/javascript">Capture(share.splashwhitemaclist)</script><TD><input name=splash_white_mac_list size=40 maxlength=1024>&nbsp;&nbsp;<script>Capture(share.splashwhitelistnote)</script>
<TR class=textCell><TD><script type="text/javascript">Capture(share.splashtrustethernet)</script><TD><INPUT name=splash_trust_ethernet_check type=checkbox >&nbsp;<script type="text/javascript">Capture(share.enable)</script>

<TR id=splash_whitelist style="display:none"><TD><script type="text/javascript">Capture(share.splashwhitelist)</script><TD><input name=splash_white_list size=40 maxlength=1024>&nbsp;&nbsp;<script>Capture(share.splashwhitelistnote)</script>
<TR id=wifidog_whitelist style="display:none"><TD><script type="text/javascript">Capture(share.splashwhitelist)</script><TD><input name=wifidog_white_list size=40 maxlength=1024>&nbsp;&nbsp;<script>Capture(share.splashwhitelistnote)</script>

<TR id=splash_url style="display:none"><TD><script type="text/javascript">Capture(share.splashurl)</script><TD><input name=splash_url size=40 maxlength=256>
<TR id=wifidog_url style="display:none"><TD><script type="text/javascript">Capture(share.splashurl)</script><TD><input name=wifidog_url size=40 maxlength=256>
<TR id=splash_auth_page_mode><TD><script type="text/javascript">Capture(share.splashauthpagemode)</script><TD><INPUT name=splash_auth_page_mode_web type=checkbox>
<TR id=splash_urlssl><TD><script type="text/javascript">Capture(share.splashurlssl)</script><TD><INPUT name=splash_url_ssl_web type=checkbox>
</TABLE>
</TABLE>
</td>
</tr>
<script>
DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
