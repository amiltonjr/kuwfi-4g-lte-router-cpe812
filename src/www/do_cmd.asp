<html>
<head>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<% html_charset(); %>
<meta name="viewport" content="width=device-width, initial-scale=1">
<LINK rel="stylesheet" type="text/css" href="style.css">
<SCRIPT language=JavaScript>
var submit_button = '<% get_web_page_name(); %>';
var http_lanport = "<% nvram_get("http_lanport"); %>";
var http_wanport= "<% nvram_get("http_wanport"); %>";
var lan_ip="<% nvram_get("lan_ipaddr"); %>";
var lan_netmask="<% nvram_get("lan_netmask"); %>";
var http_client_ip = "<% nvram_get("http_client_ip"); %>";
var runtime_wan_ip = "<% nvram_get("wan_ipaddr"); %>"; 
var lan_ipchanged = "<% nvram_get("lan_ipchanged"); %>";

var url;

function checkLansubnet(lanip, netmask, ipaddr)
{
	var ip1, ip2, ip3, ip4;
	var n1, n2, n3, n4;
	var lan1, lan2, lan3, lan4;
	var str;
	var i1, i2, i3, i4;
	var l1, l2, l3, l4;
	
	str = lanip.split(".");
	if (str.length != 4)
		return false;
	lan1 = str[0];
	lan2 = str[1];
	lan3 = str[2];
	lan4 = str[3];
	
	str = netmask.split(".");
	if (str.length != 4)
		return false;
	n1 = str[0];
	n2 = str[1];
	n3 = str[2];
	n4 = str[3];

	str = ipaddr.split(".");
	if (str.length != 4)
		return false;
	ip1 = str[0];
	ip2 = str[1];
	ip3 = str[2];
	ip4 = str[3];

	i1 = ip1&n1;
	i2 = ip2&n2;
	i3 = ip3&n3;
	i4 = ip4&n4;

	l1 = lan1&n1;
	l2 = lan2&n2;
	l3 = lan3&n3;
	l4 = lan4&n4;

	if (i1 != l1 || i2 != l2 || i3 != l3 || i4 != l4)
		return false;
	return true;
}

function getCurPageUrl ( )
{
	var url, ipAddr, httpport;

	if ( lan_ipchanged == 1 )
	{
		ipAddr = lan_ip;
		httpport = http_lanport;
	}
	else if ( checkLansubnet(lan_ip, lan_netmask, http_client_ip) == true )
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

	url = "http://" + ipAddr + ":" + httpport + "/" + submit_button;

	return url;
	
}



function to_submit()
{
	if(submit_button == "")
		history.go(-1);
	else
		document.location.href =  getCurPageUrl ( );
	
}
</SCRIPT>
</head>
<body class="dialog-page">
<form>
<div class="dialog-card"><div class="dialog-message"><script type="text/javascript">document.write(share.docmdmess);</script>.</div><div class="dialog-actions"><input class="mainbutton btn-primary" type="button" name="action" id="return1" onclick="to_submit()"><script type="text/javascript">document.getElementById("return1").value=share.sbuttonretur;</script></div></div>
</form>
</body>

