<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
	
addCfg("WANT","WanConnection","4");
addCfg("wan_hostname","HostName","<% nvram_get("wan_hostname"); %>");
addCfg("ppp_username", "pppoeUName", "<% nvram_get("ppp_username"); %>" );
addCfg("ppp_passwd", "pppoePWD", "********" );
addCfg("ppp_service", "pppoeServerName", "<% nvram_get("ppp_service"); %>" );
addCfg("ppp_idletime","pppoeIdleTime", "<% nvram_get("ppp_idletime"); %>" );
addCfg("ppp_demand", "pppoeDOD", <% nvram_get("ppp_demand"); %>);
addCfg("ppp_mtu","pppMTU","<% nvram_get("ppp_mtu"); %>");
addCfg("wan_dns_enable","dnsEn","<% nvram_get("wan_dns_enable"); %>" );
addCfg("wan_dns1","dns1","<% nvram_get( "wan_dns1"); %>");
addCfg("wan_dns2","dns2","<% nvram_get( "wan_dns2"); %>");

<% runtime_var(); %>

function submitF(f) 
{
	
	var u = cutSpace(f.ppp_username);

	if ( u =="" )
	{
		alert(wan.aler.inputusername);
		return;
	}

    	if (!rangeCheck(f.ppp_mtu,546,1492,wan.ethernet.MTUmess1)) return ;


	{
		if (!verifyIP0(f.wan_dns1,wan.ethernet.dnsipaddr)) return ;
    		
    		if (!verifyIP0(f.wan_dns2,wan.ethernet.dnsipaddr)) return ;
    		s1 = combinIP2(f.wan_dns1);
    		s2 = combinIP2(f.wan_dns2);
    		if ( (s1 != "" && s1 != "0.0.0.0") || (s2 != "" && s2 != "0.0.0.0") )
    			f.wan_dns_enable.value=1;
    		else
    			f.wan_dns_enable.value=0;
    		
    		//setCfg( "wan_dns1", s1 );
				//setCfg( "wan_dns2", s2 );
   }
  
    		
    	if ( f.ppp_idletime.value == 0 )
    		f.ppp_demand.value = 0;
    	else
    	{	
    		if (!rangeCheck(f.ppp_idletime,60,3600,wan.ethernet.hanguptime)) return ;
    		f.ppp_demand.value = 1;
    	}
		

	f.submit_button.value = "WAN_ethernet_pppoe";

	f.action.value = "Apply";

	f.submit();	
}



function init(f)
{
	var pm = getCfg("PCM");
	
	f.reset();
	cfg2Form(f);
	
	if ( pm == 0 )
		f.ppp_idletime.value = 0;
		
}

</SCRIPT>
</head>
<body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<input type=hidden name=wan_proto value=4>
<input type=hidden name=wan_dns_enable value=1>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(wan.ethernet.wansetup)</script></B>

<TR class=textCell><TD width=150><script type="text/javascript">Capture(wan.ethernet.intercontype)</script><TD colspan=2>
<select name=IPMode onChange=selectIPModeWAN(this.value)><SCRIPT>WriteWanOptions(4);</SCRIPT>
</select><tr class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.pppoeusername)</script><TD><input name=ppp_username size=25 maxlength=64>
<TR class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.pppoepasswd)</script>
<TD><input type=password name=ppp_passwd size=27 maxlength=64 value=********>
<TR class=textCell><TD>MTU<TD><input name=ppp_mtu size=25 maxlength=4 onChange=mtuCheck(this,546,1492)>&nbsp;(546~1492)
	<input name=ppp_idletime value=0 type=hidden>
	<!--
	<TR class=textCell>
		<TD>空闲自动挂断时间
			<TD><select name=ppp_idletime size=1>
				<OPTION VALUE=60>1 分钟 
					<OPTION VALUE=120>2 分钟 
						<OPTION VALUE=300>5 分钟 
							<OPTION VALUE=600>10 分钟 
								<OPTION VALUE=1800>30 分钟 
									<OPTION VALUE=3600>60 分钟 
										<OPTION VALUE=0>0 
											</select> &nbsp;(0表示永远在线) -->
											<input name=ppp_demand type=hidden>
<SCRIPT language=JavaScript>

{
var m = '<TR class=textCell><TD>'+wan.ethernet.primarydnsserver+'<TD><input name=wan_dns1 size=25 maxlength=15>&nbsp;('+wan.ethernet.option+')';

m += '<TR class=textCell><TD>'+wan.ethernet.secondarydnsserver+'<TD><input name=wan_dns2 size=25 maxlength=15>&nbsp;('+wan.ethernet.option+')';
m += '<TR class=textCell><TD>'+share.hostname+'<TD><input name=wan_hostname size=25 maxlength=16>&nbsp;('+wan.ethernet.option+')';
m += '<TR class=textCell><TD>'+wan.ethernet.servicename+'<TD><input name=ppp_service size=25 maxlength=60>&nbsp;('+wan.ethernet.option+')';

m += '<TR><TD colSpan=2>&nbsp;';
document.writeln(m);
}

</SCRIPT>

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
