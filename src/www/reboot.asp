<HTML><HEAD> <TITLE>Result</TITLE> <META HTTP-EQUIV=Pragma CONTENT=no-cache><% html_charset(); %>
<meta name="viewport" content="width=device-width, initial-scale=1">
<LINK rel="stylesheet" type="text/css" href="style.css">
</HEAD>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/updatevar.js></SCRIPT>

<SCRIPT LANGUAGE=JavaScript>
var runsec=30;
var timerID;
<% runtime_var(); %>

function getCurLocalUrl ( )
{
	var url, ipAddr, httpport;

	if ( checkLansubnet(lan_ip, lan_netmask, http_client_ip) == true )
	{
		ipAddr = lan_ip;
		httpport = http_lanport;
	}
	else
	{
		if ( runtime_wan_ip !="0.0.0.0" && runtime_wan_ip !="" )
		{
			ipAddr = runtime_wan_ip;
			httpport = http_wanport;
		}
		else
		{
			ipAddr = lan_ip;
			httpport = http_lanport;
		}
	}

	url = "http://" + ipAddr + ":" + httpport + "/";

	return url;
	
}
function go_index()
{
	alert(share.closethiswindow);
	window.close();
	parent.location = getCurLocalUrl ( ) + "index.asp";
	
}

function realReboot()
{
	runsec --;
	if ( runsec == 27 )
	{
		makeRequest("apply.cgi", "action=goReboot");
	}
	else if ( runsec <= 0 )
	{
		go_index();
		clearTimeout(timerID)
		document.getElementById('secs').innerHTML= runsec;
	}
	if ( runsec > 0 )
	{
		timerID = setTimeout('realReboot()', 1000);
		document.getElementById('secs').innerHTML= runsec;
	}	
}

function init()
{
	timerID = setTimeout('realReboot()', 1000);
}

</script>
<body class="dialog-page" onload="init()">
<form>
<div class="dialog-card"><div class="dialog-spinner"></div><div class="dialog-message">
<script>
	var submit_button = '<% get_web_page_name(); %>';
	var m = '';
	if (submit_button == 'PortMirror.asp')
	{
		var enable = <% nvram_get("port_mirror_enable"); %>;
		if (enable == 1)
			m = share.rebootmess1+". ";
		else
			m = share.rebootmess2+". ";
	}
	else if (submit_button == 'st_factory.asp')
	{
			m = share.rebootmess3+". ";
	}
	
	m += share.rebootmess4+'...';
	document.write(m);
	document.write( "<div id=reshow>" + share.wizardwaitfor10secs1 + "<font id=secs>" + runsec + "</font>" + share.wizardwaitfor10secs3 + "</div>" );
</script>
</div></div>
</form>
</body>

</HTML>
