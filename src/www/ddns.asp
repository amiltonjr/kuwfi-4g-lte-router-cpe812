<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT language=JavaScript src=js/updatevar.js></SCRIPT>
<SCRIPT>
wanIP="<% nvram_get("wan_ipaddr"); %>"

addCfg("ddns_enable","EnableDDNS",<% nvram_get("ddns_enable"); %>);
addCfg("ddns_service", "ddns_service", "<% nvram_get("ddns_service"); %>"  );
addCfg("ddns_username", "ddns_username", "<% nvram_get("ddns_username"); %>" );
addCfg("ddns_passwd", "ddns_passwd", "<% nvram_get("ddns_passwd"); %>" );
addCfg("ddns_hostname", "ddns_hostname", "<% nvram_get("ddns_hostname"); %>" );
addCfg("ddns_hash", "ddns_hash", "<% nvram_get("ddns_hash"); %>" );
 
var ddns_stat=<% nvram_get("ddns_status"); %>;
var fip = "<% nvram_get("ddns_frontip"); %>";
var ddns_en = <% nvram_get("ddns_enable"); %>;
var conStat=new Array(share.wanddnsdisconnected, share.wanddnsconnected, share.wanddnsfailed, share.wanddnsfailed);


var host;
<% runtime_var(); %>

function check_stat( stat, frontip, wanipstr )
{
	var m;
	
	if ( wanipstr=="0.0.0.0" ) stat = 0;

	if ( stat == 1 )
		m = '';
	else
		m = '<font color=red>';
	m += conStat[stat];
	m += '</font>';

	if ( stat == 2  || (stat == 1 && wanipstr != frontip) ) 
		m += '<font color=red>' + share.wanddnsisnotvalidip + frontip + '</font>';
	else if ( stat == 3 )
		m += '<font color=red>' + share.wanddnsfailednote + '</font>';
		
	document.getElementById("MSG").innerHTML=m;
	document.getElementById("WANMSG").innerHTML=wanipstr;	
} 

function init(f)
{
	
	cfg2Form(f);
	
	if ( ddns_en == 0 )
	{
		f.ddns_enable[0].checked = true;
		f.ddns_service.disabled = true;
		f.ddns_username.disabled = true;
		f.ddns_hostname.disabled = true;
		f.ddns_passwd.disabled = true;
		ddns_stat = 0;
	}
	else
	{
//		f.ddns_enable[1].checked = true;
		f.ddns_service.disabled = false;
		f.ddns_hostname.disabled = false;
		f.ddns_hostname.disabled = false;
		f.ddns_passwd.disabled = false;
	}
	selectDDNS();	
	check_stat(ddns_stat, fip, wanIP);
		
}

function submitF(f) 
{
	form2Cfg(f);
	f.submit_button.value = "ddns";
	f.action.value = "Apply";
  	f.submit();
}

function EnElements(f)
{
	if ( f.ddns_enable[0].checked == true )
	{
		f.ddns_service.disabled = true;
		f.ddns_hostname.disabled = true;
		f.ddns_username.disabled = true;
		f.ddns_passwd.disabled = true;
	}
	else
	{
		f.ddns_service.disabled = false;
		f.ddns_hostname.disabled = false;
		f.ddns_username.disabled = false;
		f.ddns_passwd.disabled = false;
	}
}

function refreshDDNS(f)
{
	f.refresh_ddns.value=1;
	f.submit_button.value = "ddns";
	f.action.value = "Apply";
	f.submit();
}

function selectDDNS()
{
	var idx = document.frmSetup.ddns_service.selectedIndex;
	if ( idx == 1 )
	{
		 ShowDocumentId( "hash" );
	}
	else
		 HiddenDocumentId( "hash" );
}

var update_timeout = 2;

function updateclientstatusHTML(str)
{
	var all_str = new Array();
	all_str = str.split("\n");
	if ( all_str.length <3 ) return;

	check_stat(parseInt(all_str[0]), all_str[1], all_str[2]);
}

function updateclientstatus()
{
   makeRequest("updateNvram.cgi", "ddns_status&ddns_frontip&wan_ipaddr");
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=refresh_ddns value=1>

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY><TR><TD colspan=2 class=titleCell><script type="text/javascript">Capture(share.wanddnsdynamicdns)</script>
<TR><TD width=150 class=textCell>DDNS
<TD class=textCell>
	<input type=radio name=ddns_enable value=0 onclick=EnElements(this.form)> &nbsp;<script type="text/javascript">Capture(share.disable)</script> 
	<input type=radio name=ddns_enable value=1 onclick=EnElements(this.form)> &nbsp;<script type="text/javascript">Capture(share.enable)</script> 
	<TR><TD class=textCell>&nbsp;<TD class=textCell>&nbsp;
	<TR><TD class=textCell><script type="text/javascript">Capture(share.ddnsservice)</script> <TD class=textCell><select name=ddns_service size=0 onchange=selectDDNS()>
	<option VALUE=dyndns.org> dyndns.org 
	<option VALUE=freedns.afraid.org> freedns.afraid.org
	<option VALUE=zoneedit.com> www.zoneedit.com
	<option VALUE=no-ip.com> www.no-ip.com
	<option VALUE=oray.com> oray.com
	<option VALUE=pubyun.com> 3322.org (pubyun) 
	</select>
	<TR><TD class=textCell><script type="text/javascript">Capture(share.username)</script><TD class=textCell>
	<input name=ddns_username maxlength=31 size=25>&nbsp;&nbsp;(<script type="text/javascript">Capture(share.wanddnsmaxchar)</script>) 
	<TR><TD class=textCell><script type="text/javascript">Capture(share.passwd)</script><TD class=textCell>
	<input type=password name=ddns_passwd maxlength=31  size=25>&nbsp;&nbsp;(<script type="text/javascript">Capture(share.wanddnsmaxchar)</script>) 
	<TR><TD class=textCell><script type="text/javascript">Capture(share.wanddnshostnameregistration)</script><TD class=textCell>
	<input name=ddns_hostname maxlength=126 size=25>&nbsp;

	<TR id=hash class="off" ><TD class=textCell><script type="text/javascript">Capture(share.wanddnshostnamehash)</script><TD class=textCell>
	<input name=ddns_hash maxlength=126 size=25>&nbsp;</tr>

	<TR><TD class=textCell>&nbsp;
		<TD class=textCell>&nbsp;
		<TR><TD class=textCell height=20><script type="text/javascript">Capture(share.wanddnscurrentaddr)</script><TD class=textCell id=WANMSG>
		<TR><TD class=textCell height=20><script type="text/javascript">Capture(share.wanddnsstatus)</script></TD><TD class=textCell id=MSG></TD></TR> 
	<TR><TD colSpan=2 height=3>&nbsp;<input name=retryTime type=hidden>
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

<script>
if ( ddns_en )
{
	updateclientstatus();
	InitializeTimer_status(0);	
}
</script>
