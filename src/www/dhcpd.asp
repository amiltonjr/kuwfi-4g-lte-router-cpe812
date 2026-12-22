<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>


addCfg("dhcp_start","dhcpStart","<% nvram_get("dhcp_start"); %>" );
addCfg("dhcp_end","dhcpEnd","<% nvram_get("dhcp_end"); %>" );
addCfg("dhcp_enable","dhcpStatus","<% nvram_get("dhcp_server_enable"); %>");

addCfg("dhcp_lease", "dhcp least time", "<% nvram_get("dhcp_lease"); %>");

<% runtime_var(); %>

function init(f)
{
	var en = <% nvram_get("dhcp_server_enable"); %>;
	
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
		var m = share.landhcpdinvalidnetmask;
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

function submitF(f)
{
	
	
	
	f.dhcp_server_enable.value = 0;
	if ( f.dhcp_enable.checked == true )
	{
		if (f.dhcp_start.value == oldip || f.dhcp_end.value == oldip)
		{
			alert(share.landhcpdalerdhcpaddrlanaddrnotbesame);
			return;
		}
		if (!verifyIP2(f.dhcp_start,share.landhcpdstartip)) return ;
		if (!verifyIP2(f.dhcp_start,share.landhcpdendip)) return ;
		f.dhcp_server_enable.value = 1;
		
		if (!checkLansubnet(oldip, lannetmask, f.dhcp_start.value))
		{
			alert(share.landhcpdalerdhcpstartaddrlanonesegment);
			return;
		}
		if (!checkLansubnet(oldip, lannetmask, f.dhcp_end.value))
		{
			alert(share.landhcpdalerdhcpendaddrlanonesegment);
			return;
		}
	}

	
	
	f.submit_button.value = "dhcpd";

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
		SelDSE(f);
	}
	else
	{
		f.dhcp_start.disabled = true;
		f.dhcp_end.disabled = true;
		f.dhcp_lease.disabled = true;
	}
}

function SelDSE(f)
{
	var ds, de, w;

	if ( f.dhcp_enable.checked == false ) return;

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
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TR><TD class=titleCell colspan=2><font color=blue><script type="text/javascript">Capture(share.landhcpddhcpdsetup)</script><TD class=titleCell>&nbsp;
<TR><TD class=textCell><input type=checkbox name=dhcp_enable value=1 onclick=EnSE(this.form)><script type="text/javascript">Capture(share.landhcpdenabledhcpd)</script>
 <TR>
    <TD class=textCell><script type="text/javascript">Capture(share.landhcpdstartaddr)</script></TD>
    <TD class=textCell width="450">
	<INPUT name=dhcp_start maxLength=15 size=17></TD>
	<TD class=textCell rowspan=2>
</TR>
  <TR>
    <TD class=textCell><script type="text/javascript">Capture(share.landhcpdendaddr)</script></TD>
    <TD class=textCell>
	<INPUT name=dhcp_end maxLength=15 size=17></TD></TR>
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
