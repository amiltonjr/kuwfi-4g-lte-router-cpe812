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
	var en = "<% nvram_get("dhcp_server_enable"); %>";
	
	cfg2Form(f);
	
	if ( en == 0 )
	{
		f.dhcp_start.disabled = true;
		f.dhcp_end.disabled = true;
		f.dhcp_lease.disabled = true;
	}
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
	f.lan_ipaddr.value = Trim(f.lan_ipaddr.value);
	f.lan_netmask.value = Trim(f.lan_netmask.value);
	f.dhcp_start.value = Trim(f.dhcp_start.value);
	f.dhcp_end.value = Trim(f.dhcp_end.value);

    ipaddrsplit=f.lan_ipaddr.value.split('.');
    dhcpstartsplit=f.dhcp_start.value.split('.');
	dhcpendsplit=f.dhcp_end.value.split('.');
	
    if(checkaddr("ips")==0) return;
		
	if (!verifyIP2(f.lan_ipaddr,' '+share.ipaddrnospace)) return ;
  	if (!valid_netmask(f.lan_netmask.value)) return;
  
	f.dhcp_server_enable.value = 0;
	if ( f.dhcp_enable.checked == true )
	{
	    if(checkaddr("starts")==0) return;
		if(checkaddr("ends")==0) return;
		
		if(Number(dhcpstartsplit[3]) <= Number(ipaddrsplit[3]) && Number(dhcpendsplit[3]) >= Number(ipaddrsplit[3]))
		{
			alert(share.landhcpdattentionmess);
			return;
		}
		
		if (Number(dhcpendsplit[3])>255){
			alert(share.landhcpdalerdhcpendtoolarge);
			return;
		}
		
		if(Number(dhcpstartsplit[3])>Number(dhcpendsplit[3])){
	       alert(share.landhcpdalerdhcpendstart);
	       return;
	    }   
		
		if (!verifyIP2(f.dhcp_start,share.landhcpdstartip)) return ;
		if (!verifyIP2(f.dhcp_start,share.landhcpdendip)) return ;
		f.dhcp_server_enable.value = 1;
		
		if (!checkLansubnet(f.lan_ipaddr.value, f.lan_netmask.value, f.dhcp_start.value))
		{
			alert(share.landhcpdalerdhcpstartaddrlanonesegment);
			return;
		}
		if (!checkLansubnet(f.lan_ipaddr.value, f.lan_netmask.value, f.dhcp_end.value))
		{
			alert(share.landhcpdalerdhcpendaddrlanonesegment);
			return;
		}
	
		if(Number(dhcpstartsplit[3])<Number(ipaddrsplit[3])&&Number(dhcpendsplit[3])>Number(ipaddrsplit[3])){
		    f.dhcp_start.value="";
			t1=parseInt(ipaddrsplit[3])+1;
		    for(i = 0; i < 3; i++){
			    f.dhcp_start.value = f.dhcp_start.value + ipaddrsplit[i] + ".";
			}
			f.dhcp_start.value = f.dhcp_start.value +t1;
		}
		
		if (!number_check(f.dhcp_lease.value))
				return;
		
		if (Number(f.dhcp_lease.value)>99999)
		{
			alert(share.landhcpdalerdhcplease);
			return;
		}
	}
	
	if ( lan_ip != f.lan_ipaddr.value )
		f.lan_ipchanged.value = 1;
	else
		f.lan_ipchanged.value = 0;
	
	f.submit_button.value = "LAN_DHCPS";

	f.action.value = "Apply";

	f.submit();
}

function EnSE(f)
{
	if ( f.dhcp_enable.checked == true )
	{
		f.dhcp_start.disabled = false;
		f.dhcp_end.disabled = false;
		f.dhcp_lease.disabled = false;
	}
	else
	{
		f.dhcp_start.disabled = true;
		f.dhcp_end.disabled = true;
		f.dhcp_lease.disabled = true;
	}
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
<input type=hidden name=lan_ipchanged>
<input type=hidden name=action value="Apply">

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=3><id="lansettup"><script type="text/javascript">Capture(share.lansetlansetup)</script>
	<TR><TD width=110 class=textCell id="ipaddress"><script type="text/javascript">Capture(share.ipaddr)</script><TD width=250 class=textCell colspan=2><input id=ips name=lan_ipaddr maxLength=15 size=17>
	<TR><TD class=textCell id="netmask"><script type="text/javascript">Capture(share.subnetmask)</script><TD class=textCell colspan=2><input name=lan_netmask maxLength=15 size=17>
<TR><TD colSpan=3 height=10>&nbsp;
	<hr>
<TR><TD class=titleCell colspan=2><script type="text/javascript">Capture(share.landhcpddhcpdsetup)</script><TD class=titleCell>&nbsp;
<TR><TD class=textCell><input type=checkbox name=dhcp_enable value=1 onclick=EnSE(this.form)><script type="text/javascript">Capture(share.landhcpdenabledhcpd)</script>
 <TR>
    <TD class=textCell><script type="text/javascript">Capture(share.landhcpdstartaddr)</script></TD>
    <TD class=textCell width="450">
	<INPUT id=starts name=dhcp_start maxLength=15 size=17></TD>
	<TD class=textCell rowspan=2>
</TR>
  <TR>
    <TD class=textCell><script type="text/javascript">Capture(share.landhcpdendaddr)</script></TD>
    <TD class=textCell>
	<INPUT id=ends name=dhcp_end maxLength=15 size=17></TD></TR>
	<TR>
    <TD class=textCell><script type="text/javascript">Capture(share.landhcpdleasetime)</script></TD>
    <TD class=textCell>
	<INPUT name=dhcp_lease maxLength=8 size=8>&nbsp;<script type="text/javascript">Capture(share.minute)</script></TD></TR>
 <TR><TD class=noteCell colspan=3><B><script type="text/javascript">Capture(share.attention)</script>:</B>&nbsp;<script type="text/javascript">Capture(share.landhcpdattentionmess)</script>.
 	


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
