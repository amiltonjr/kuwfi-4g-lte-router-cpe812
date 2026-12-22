<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("lan_ipaddr","LanIpAddress","<% nvram_get("lan_ipaddr"); %>" );
addCfg("lan_netmask", "LanNetMask","<% nvram_get("lan_netmask"); %>" ); 

addCfg("dhcp_start","dhcpStart","<% nvram_get("dhcp_start"); %>" );
addCfg("dhcp_end","dhcpEnd","<% nvram_get("dhcp_end"); %>" );
addCfg("dhcp_enable","dhcpStatus","<% nvram_get("dhcp_server_enable"); %>");
addCfg("dhcp_lease", "dhcp least time", "<% nvram_get("dhcp_lease"); %>");

<% runtime_var(); %>

function init(f)
{
	
	cfg2Form(f);
	
    	menuFix();
	if(sele_3g=="5")
		show_sig_pic("pic",signalstrength);
}


function number_check(v) {
var m = share.messinvanum+".";
var t = /[^0-9]{1,}/;
if (t.test(v))
{
alert(m) ;

return 0;
}
return 1 ;
}
function valid_netmask(netmask)
{
		var m = share.lansetinvalnetmask;
		var i = 0;
		var str = netmask.split(".");
		var d, d1, d2, d3, d4;
		if (str.length != 4)
		{
			alert(m);
			return 0;
		}
		for (i = 0; i < 4; i++)
			if (!number_check(str[i]))
				return;
		d1 = parseInt(str[0]);
		d2 = parseInt(str[1]);
		d3 = parseInt(str[2]);
		d4 = parseInt(str[3]);
		if (d1 != 255)
		{
			alert(m);
			return 0;
		}
		d = d4;
		if( !(d==0 || d==128 || d==192 || d==224 || d==240 || d==248 || d==252 || d==254 || d==255))
		{
			alert(m);
			return 0;
		}
		d = d3;
		if( !(d==0 || d==128 || d==192 || d==224 || d==240 || d==248 || d==252 || d==254 || d==255))
		{
			alert(m);
			return 0;
		}
		d = d2;
		if( !(d==0 || d==128 || d==192 || d==224 || d==240 || d==248 || d==252 || d==254 || d==255))
		{
			alert(m);
			return 0;
		}
		return 1;
	}
	
function checkaddr(id)
{
    splitvalue=document.getElementById(id).value.split('.');
	
	for(i=0;i<4;i++){
	   if(isNaN(splitvalue[i])){
	       if(id=="ips")
	           alert(share.landhcpdaleripisnotdigit);
		   else if(id=="starts")
	           alert(share.landhcpdalerdhcpstartisnotdigit);
		   else if(id=="ends")
	           alert(share.landhcpdalerdhcpendisnotdigit);
		   return 0;
	   }	      
	}
	
	return 1;	
}

function submitF(f)
{
    ipaddrsplit=f.lan_ipaddr.value.split('.');
  
    if(checkaddr("ips")==0) return;
		
	if (!verifyIP2(f.lan_ipaddr,' '+share.ipaddrnospace)) return ;
  	if (!valid_netmask(f.lan_netmask.value)) return;
 
	
	
	
	f.submit_button.value = "LAN_DHCPS_AP";

	f.action.value = "Apply";

	f.submit();
}

</SCRIPT>
</HEAD>
<body onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=dhcp_server_enable value="">
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=3><font color=blue id="lansettup"><script type="text/javascript">Capture(share.lansetlansetup)</script>
	<TR><TD width=110 class=textCell id="ipaddress"><script type="text/javascript">Capture(share.ipaddr)</script><TD width=250 class=textCell colspan=2><input id=ips name=lan_ipaddr maxLength=15 size=17>
	<TR><TD class=textCell id="netmask"><script type="text/javascript">Capture(share.subnetmask)</script><TD class=textCell colspan=2><input name=lan_netmask maxLength=15 size=17>
<TR><TD colSpan=3 height=10>&nbsp;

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
