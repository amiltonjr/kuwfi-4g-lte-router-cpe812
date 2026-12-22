<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("wan_check_mode","wan_check_mode","<% nvram_get("wan_check_mode"); %>");
addCfg("wan_check_target", "wan_check_target", "<% nvram_get("wan_check_target"); %>");
addCfg("gateway_enable", "gateway enable", "<% nvram_get("wan_check_gateway"); %>");
addCfg("wan_check_ipaddr", "wan ipaddr", "<% nvram_get("wan_check_ipaddr"); %>");

addCfg("backup4g_network","backup4g_network","<% nvram_get("backup4g_network"); %>");

<% runtime_var(); %>

function selectBackupNetwork(f)
{
	var d = Number(f.backup4g_network.value);
	
	switch (d)
	{
		case 0:
			f.wanDetectDelay.disabled = true;
			f.wanDetectAddrList.disabled = true;
			break;
		case 1:
			f.wanDetectDelay.disabled = false;
			f.wanDetectAddrList.disabled = false;
			break;
	}
}

function init(f)
{
	var mode = <% nvram_get("wan_check_mode"); %>;
	if (mode == 0)
	{
		f.wan_check_interval.disabled = true;
		f.wan_check_number.disabled = true;
		f.wan_check_target.disabled = true;
		f.gateway_enable.disabled = true;
		f.wan_check_ipaddr.disabled = true;
	}
	else
	{
		f.wan_check_interval.disabled = false;
		f.wan_check_number.disabled = false;
		f.wan_check_target.disabled = false;
		f.gateway_enable.disabled = false;
		f.wan_check_ipaddr.disabled = false;
	}
	var tarstr = '<% nvram_get("wan_check_target"); %>';
	if (tarstr == 'arp')
	{
			f.gateway_enable.disabled = true;
			f.wan_check_ipaddr.disabled = true;
	}
	else if (tarstr == 'icmp')
	{
		  f.gateway_enable.disabled = false;
			f.wan_check_ipaddr.disabled = false;	
	}
	var gee = <% nvram_get("wan_check_gateway"); %>;
	if (gee == 1)
		f.wan_check_ipaddr.disabled = true;
	else
		f.wan_check_ipaddr.disabled = false;
	
	if ( basemode == "1" )
	{
		ShowDocumentId("backupnetwork");
	}

	cfg2Form(f);
	selectMonitor(f);
	
}

function selectMonitor(f)
{
	var d = Number(f.wan_check_mode.value);
	
	switch (d)
	{
		case 0:
			f.wan_check_interval.disabled = true;
			f.wan_check_number.disabled = true;
			f.wan_check_target.disabled = true;
			f.gateway_enable.disabled = true;
			f.wan_check_ipaddr.disabled = true;

			f.backup4g_network.disabled = true;
			f.wanDetectDelay.disabled = true;
			f.wanDetectAddrList.disabled = true;
			break;
		case 1:
			f.wan_check_interval.disabled = false;
			f.wan_check_number.disabled = false;
			f.wan_check_target.disabled = false;
			f.gateway_enable.disabled = false;
			f.wan_check_ipaddr.disabled = false;

			f.backup4g_network.disabled = false;
			
			selectBackupNetwork(f);
			break;
	}
}

function submitF(f)
{
	
/*	if (!rangeCheck(f.wan_check_interval, 1, 360, share.wanmonitorwanintervaltime)) 
		return;
	if (!rangeCheck(f.wan_check_number, 1, 360, share.wanmonitorwandetection)) 
		return; */
	if (!f.gateway_enable.checked && f.wan_check_target.value == 'icmp' && f.wan_check_mode.value == '1')
	{
		//if (!verifyIP2(f.wan_check_ipaddr,"Ö÷»úµØÖ·")) 
		//	return ;
	}
	if (f.wan_check_target.value == 'arp' && wan_proto == 4)
	{
		alert(share.wanmonitorarpmess);
		return;
	}

  	if (f.gateway_enable.checked)
  		f.wan_check_gateway.value = 1;
 	 else
  		f.wan_check_gateway.value = 0;
  	
	f.submit_button.value = "WAN_monitor";
	f.action.value = "Apply";
  	f.submit();  	
	
}

function selectTarget(f)
{
	if (f.wan_check_target.value == 'arp')
	{
		 
			f.gateway_enable.disabled = true;
			f.wan_check_ipaddr.disabled = true;
	}
	else if (f.wan_check_target.value == 'icmp')
	{
			
			f.gateway_enable.disabled = false;
			f.wan_check_ipaddr.disabled = false;	
	}
}

function selectGateway(f)
{
	if (f.gateway_enable.checked)
		f.wan_check_ipaddr.disabled = true;
	else
		f.wan_check_ipaddr.disabled = false;
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=action value="">
<input type=hidden name=change_action>
<input type=hidden name=wan_check_gateway value="">

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD class=titleCell colspan=2><B><script type="text/javascript">Capture(share.wanmonitorwandisconcheck)</script></B>
<TR class=textCell><TD width=150><script type="text/javascript">Capture(share.wanmonitordisconcheck)</script><TD><select name=wan_check_mode onchange=selectMonitor(document.frmSetup)>
	<option value=0><script type="text/javascript">Capture(share.disable)</script></option>
	<option value=1><script type="text/javascript">Capture(share.enable)</script></option>
</select>
<TR class=textCell><TD width=150><script type="text/javascript">Capture(share.wanmonitorchecktarget)</script><TD><select name=wan_check_target onchange=selectTarget(document.frmSetup)>
	<option value=arp><script type="text/javascript">Capture(share.wanmonitorsendarptogateway)</script></option>
	<option value=icmp><script type="text/javascript">Capture(share.wanmonitorsendicmptohost)</script></option>
</select>
<TR> <TD width=150><TD><input type=checkbox value=0 name=gateway_enable onclick='selectGateway(this.form)'><script type="text/javascript">Capture(share.wanmonitorgatewayaddr)</script>
<TR> <TD width=150><TD><script type="text/javascript">Capture(share.wanmonitorhostaddr)</script>:&nbsp;<input type=text value="" size=15 maxlength=80 name=wan_check_ipaddr>(<script type="text/javascript">Capture(share.wanmonitorsupportipaddressdomainname)</script>)
			
<TR class=textCell><TD><script type="text/javascript">Capture(share.wanmonitortimeinterval)</script><TD><input type=text name=wan_check_interval size=3 maxlength=3 value=<% nvram_get("wan_check_interval"); %>>&nbsp;<script type="text/javascript">Capture(share.seconds)</script>
<TR class=textCell><TD><script type="text/javascript">Capture(share.wanmonitorretrytime)</script><TD><input type=text name=wan_check_number size=3 maxlength=3 value=<% nvram_get("wan_check_number"); %>>&nbsp;<script type="text/javascript">Capture(share.wanmonitortimes)</script>


<TR class=textCell><TD colspan=2><hr>
<table id="backupnetwork" name="backupnetwork" style="display:none" width=100%>
<TR class=textCell><TD colspan=2>
<TR class=textCell><TD><B><script type="text/javascript">Capture(share.use4gbackuptitle)</script></B></TD><br></TR>
<TR class=textCell><TD width=260>
      <script type="text/javascript">Capture(share.use4gbackup)</script><TD><select name=backup4g_network onchange=selectBackupNetwork(document.frmSetup)>
	<option value=0><script type="text/javascript">Capture(share.disable)</script></option>
	<option value=1><script type="text/javascript">Capture(share.enable)</script></option>
</select>
<TR class=textCell><TD width=260><script type="text/javascript">Capture(share.checkmaindely)</script>
<td><input type=text name=wanDetectDelay size=3 maxlength=3 value=<% nvram_get("wanDetectDelay"); %>>&nbsp;<script>Capture(share.seconds + "&nbsp;" + share.wanmonitorrecoverynote);</script>
<TR class=textCell><TD width=260><script type="text/javascript">Capture(share.checkmainiplist)</script>
<td><input type=text name=wanDetectAddrList size=30 maxlength=256 value=<% nvram_get("wanDetectAddrList"); %>>

</table>
</td></tr>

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
