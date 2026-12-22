<HTML><HEAD><META HTTP-EQUIV=Pragma CONTENT=no-cache><% html_charset(); %><meta name="viewport" content="width=device-width, initial-scale=1">
<LINK rel="stylesheet" type="text/css" href="style.css">
</HEAD>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/updatevar.js></SCRIPT>
<SCRIPT LANGUAGE=JavaScript>

var runsec=30;
var timerID;

function go_index()
{
	alert(share.closethiswindow);
	window.close();
	parent.location ='http://<% nvram_get("lan_ipaddr"); %>:'+ '<% nvram_get("http_lanport"); %>' + "/index.asp";
}

function realReboot()
{
	runsec --;
	if ( runsec == 28 )
	{
		makeRequest("apply.cgi", "action=goReboot");
	}
	else if ( runsec <= 0 )
	{
		go_index();
		clearTimeout(timerID)
		
	}
	if ( runsec > 0 )
	{
		timerID = setTimeout('realReboot()', 1000);
	}
	document.getElementById('secs').innerHTML= share.wizardwaitfor10secs1 + runsec +  share.wizardwaitfor10secs3;	
}

function show_result()
{
	var msg,btn;
	var url;
	var ok = <% nvram_get("upgrade_result"); %>;
	if (ok == 0)
		msg = share.useccessseccessmess1+"...";
	else
		msg =share.useccessfailmess1+".";
	if (ok != 0)
		btn='<input type="button" class="mainbutton btn-primary" value="'+share.sbuttonretur+'" onclick="gurl()">';
	else
		btn = '';		

	document.getElementById("MSG").innerHTML=msg+" ";
	document.getElementById("BTN").innerHTML=btn;
	if ( ok == 0 )
		timerID = setTimeout('realReboot()', 1000);
}

</SCRIPT>
<body class="dialog-page" onload="show_result()">
<form>
<div class="dialog-card"><div class="dialog-spinner"></div><div id="MSG" class="dialog-title"></div><div id="secs" class="dialog-message"></div><div id="BTN" class="dialog-actions"></div></div>
</form>
</body>


</HTML>
