<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
addCfg("WANT","WanConnection","3");
addCfg("wan_bridge_ipaddr","WanIpAddress","<% nvram_get("wan_bridge_ipaddr"); %>");
addCfg("wan_bridge_netmask","WanNetMask","<% nvram_get("wan_bridge_netmask"); %>");
addCfg("wan_bridge_gateway","WanGateWayIP","<% nvram_get("wan_bridge_gateway"); %>");
addCfg("wan_bridge_start", "start", "<% nvram_get("wan_bridge_start"); %>");
addCfg("wan_bridge_end", "end", "<% nvram_get("wan_bridge_end"); %>");
addCfg("wan_mtu","bridgeMTU","<% nvram_get("wan_mtu"); %>");
addCfg("wan_dns_enable","dnsEn",<% nvram_get("wan_dns_enable"); %> );
addCfg("wan_dns1","dns1","<% nvram_get( "wan_dns1"); %>");
addCfg("wan_dns2","dns2","<% nvram_get( "wan_dns2"); %>");

<% runtime_var(); %>

function submitF(f){

	if (!verifyIP2(f.wan_bridge_ipaddr,share.ipaddrnospace)) return ;
    if (!ipMskChk(f.wan_bridge_netmask,share.subnetmask)) return ;
    
    if (!verifyIP2(f.wan_bridge_gateway,wan.ethernet.defgateway)) return ;

		if (!verifyIP2(f.wan_bridge_start, wan.ethernet.instartaddr)) return;
		if (!verifyIP2(f.wan_bridge_end, wan.ethernet.inendaddr)) return;
		
		
    s1 = combinIP2(f.wan_bridge_ipaddr);

    if ( s1 == lanip )
    	{ alert(wan.aler.waniprouteripnotbesame); return; }

    s2 = combinIP2(f.wan_bridge_gateway);
 
    if ( s2 == lanip )
    	{ alert(wan.aler.gatewayipnotbesame); return; }

    if (s1==s2) { alert(wan.aler.ipgatewaysame); return; }
    

     	if (!verifyIP0(f.wan_dns1,wan.ethernet.dnsipaddr)) return ;
    		
    	if (!verifyIP0(f.wan_dns2,wan.ethernet.dnsipaddr)) return ;
    	
    	s1 = combinIP2(f.wan_dns1);
    	s2 = combinIP2(f.wan_dns2);
    		   	
	if ((s1 == "" || s1 == "0.0.0.0") && (s2 == "" || s2 == "0.0.0.0"))
	{
		alert(wan.aler.inputopnednsipleast);
		return;
	}
    	if ( (s1 != "" && s1 != "0.0.0.0") || (s2 != "" && s2 != "0.0.0.0") )
    		f.wan_dns_enable.value=1;
    	else
    			f.wan_dns_enable.value=0;

    
    if (!rangeCheck(f.wan_mtu,576,1500,wan.ethernet.MTUmess1)) return ;
		form2Cfg(f);
	
		s1 = combinIP2(f.wan_bridge_ipaddr);
    s2 = combinIP2(f.wan_bridge_gateway);
    s1 = combinIP2(f.wan_bridge_netmask);
	
	
	f.submit_button.value = "WAN_ethernet_transbridge";

	f.action.value = "Apply";

  f.submit();
}



function init(f)
{
	cfg2Form(f);
}
</SCRIPT>
</head>
<body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=wan_proto value=3>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=wan_dns_enable value=1>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(wan.ethernet.wansetup)</script></B>
<TR class=textCell><TD width=150><script type="text/javascript">Capture(wan.ethernet.intercontype)</script><TD colspan=2>
<select name=IPMode onChange=selectIPModeWAN(this.value)><SCRIPT>WriteWanOptions(3);</SCRIPT>

</select>
<TR class=textCell><TD><script type="text/javascript">Capture(share.ipaddr)</script><TD><input name=wan_bridge_ipaddr size=25 maxlength=15>
<TR class=textCell><TD><script type="text/javascript">Capture(share.subnetmask)</script><TD><input name=wan_bridge_netmask size=25 maxlength=15>
<TR class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.defaultgateway)</script><TD><input name=wan_bridge_gateway size=25 maxlength=15>
<TR class=textCell><TD>MTU<TD><input name=wan_mtu size=25 maxlength=4 onChange=mtuCheck(this,576,1500)>&nbsp;(576~1500)
<TR class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.primarydnsserver)</script><TD><input name=wan_dns1 size=25 maxlength=15>
<TR class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.secondarydnsserver)</script><TD><input name=wan_dns2 size=25 maxlength=15>&nbsp;(<script type="text/javascript">Capture(wan.ethernet.option)</script>)
<TR class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.insidenetip)</script><TD><input name=wan_bridge_start size=15 maxlength=15><script type="text/javascript">Capture(share.to)</script><input name=wan_bridge_end size=16 maxlength=15>
<TR class=textCell><TD>&nbsp;<TD>&nbsp;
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
