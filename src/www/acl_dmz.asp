<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>
var dmzipaddr = "<% nvram_get("dmz_ipaddr"); %>";
var dmzipstr = dmzipaddr.split(".");

var max=10;

<% runtime_var(); %>

function init(f)
{
	var m=getCfg("DMZ");
	
	var enable = <% nvram_get("dmz_enable"); %>;
	
	
	if (enable == 1)
	{
		f.dmz_enable[1].checked=true;
		f.dmz_enable[0].checked=false;
		f.ip1.disabled = false;
		f.ip2.disabled = false;
	}
	else
	{
		f.dmz_enable[1].checked=false;
		f.dmz_enable[0].checked=true;
		f.ip1.disabled = true;
		f.ip2.disabled = true;
	}
	

	f.ip1.value = dmzipstr[2];
	f.ip2.value = dmzipstr[3];
	cfg2Form(f);
	
}


function submitF(f) 
{
	var m;

	form2Cfg(f);

  	f.dmz_ipaddr.value = netip[0] + '.' + netip[1] + '.' + f.ip1.value + '.' + f.ip2.value;
  
	if (!verifyIP2(f.dmz_ipaddr,' '+share.ipaddrnospace)) 
			return ;
	if (f.dmz_enable[1].checked)
	{
		if (!checkLansubnet(lan_ip, lan_netmask, f.dmz_ipaddr.value))
		{
			alert(share.sysserdmzalerdmzhostlan+"!");
			return;
		}
	}
	
	f.submit_button.value = "acl_dmz";

	f.action.value = "Apply";

  	f.submit();
	
}


function EnDMZ(f)
{
	if ( f.dmz_enable[0].checked == true )
	{
		f.ip1.disabled = true;
		f.ip2.disabled = true;
	}
	else
	{
		f.ip1.disabled = false;
		f.ip2.disabled = false;
	}
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<input type=hidden name=dmz_ipaddr value=''>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	<TABLE width=100% cellSpacing=0 cellPadding=1 border=0>
<TR><TD class=titleCell colspan=2>&nbsp;<B><script type="text/javascript">Capture(share.sysserdmzdmz)</script></B>
	<TR><TD class=textCell colspan=2> &nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">Capture(share.sysserdmzdmzmess)</script>:
	<TR><TD class=textCell colspan=2><BLOCKQUOTE>&nbsp;&nbsp;&nbsp;&nbsp;<input name=dmz_enable type=radio value=0 onclick=EnDMZ(this.form)>
&nbsp;<script type="text/javascript">Capture(share.sysserdmzdiscard)</script><BR>&nbsp;&nbsp;&nbsp;&nbsp;<input name=dmz_enable type=radio value=1 onclick=EnDMZ(this.form)>
&nbsp;<script type="text/javascript">Capture(share.sysserdmzredirecttodmz)</script>&nbsp;&nbsp;<FONT color=red>(<script type="text/javascript">Capture(share.sysserdmzreducesafety)</script>)</font></BLOCKQUOTE>
<tr><td>&nbsp;</td></tr><TR class=textCell><TD width="150">&nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">Capture(share.sysserdmzdmzip)</script>:<TD width="400">
<script>
	var tmpsubip = netip[0] + '.' + netip[1] + '.';
	document.write(tmpsubip);
</script>
<input name=ip1 size=3 maxlength=3>.
<input name=ip2 size=3 maxlength=3>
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
