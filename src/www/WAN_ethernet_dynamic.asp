<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>
addCfg("WANT","WanConnection","2");
addCfg("wan_hostname","HostName",'<% nvram_get("wan_hostname"); %>');
addCfg("wan_mtu","dynamicMTU",'<% nvram_get("wan_mtu"); %>');
addCfg("wan_dns_enable","dnsEn",'<% nvram_get("wan_dns_enable"); %>' );
addCfg("wan_dns1","dns1",'<% nvram_get( "wan_dns1"); %>');
addCfg("wan_dns2","dns2",'<% nvram_get( "wan_dns2"); %>');

<% runtime_var(); %>

function init(f)
{
	cfg2Form(f);
}

function submitF(f)
{
if (!verifyIP0(f.wan_dns1,wan.ethernet.dnsipaddr)) return ;
    		
    		if (!verifyIP0(f.wan_dns2,wan.ethernet.dnsipaddr)) return ;
    		s1 = combinIP2(f.wan_dns1);
    		s2 = combinIP2(f.wan_dns2);
    		if ( (s1 != "" && s1 != "0.0.0.0") || (s2 != "" && s2 != "0.0.0.0") )
    			f.wan_dns_enable.value=1;
    		else
    			f.wan_dns_enable.value=0;
    		
  if (f.wan_mtu.length) if (!rangeCheck(f.wan_mtu,576,1500,wan.ethernet.MTUmess1)) return ;
	
	
  f.submit_button.value = "WAN_ethernet_dynamic";

	f.action.value = "Apply";

  f.submit();	
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=wan_proto value=2>
<input type=hidden name=action value="Apply">	
<input type=hidden name=wan_dns_enable value=1>

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(wan.ethernet.wansetup)</script></B>
<TR class=textCell><TD width=150 class=textCell><script type="text/javascript">Capture(wan.ethernet.intercontype)</script><TD colspan=2>
<select name=IPMode onChange=selectIPModeWAN(this.value)><SCRIPT>WriteWanOptions(2);</SCRIPT>

</select>
<TR class=textCell><TD>MTU<TD><input name=wan_mtu size=25 maxlength=4 onChange=mtuCheck(this,576,1500)>&nbsp;&nbsp;(576~1500)
<SCRIPT language=JavaScript>

{
 var m ='<TR class=textCell><TD>'+wan.ethernet.primarydnsserver+'<TD><input name=wan_dns1 size=25 maxlength=15>&nbsp;&nbsp;('+wan.ethernet.option+')';

m+= '<TR class=textCell><TD>'+wan.ethernet.secondarydnsserver+'<TD><input name=wan_dns2 size=25 maxlength=15>&nbsp;&nbsp;('+wan.ethernet.option+')';
m+= '<TR class=textCell><TD>'+share.hostname+'<TD><input type=text name=wan_hostname size=25 maxlength=16>&nbsp;&nbsp;('+wan.ethernet.option+')';
document.writeln(m);
}
</SCRIPT>

</TABLE></td>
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
