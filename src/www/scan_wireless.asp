<html>
<head>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<script>

var startIndex = -1;
var curSelect = ""; 
var curSelectBssid = "";
var curSelectMac = "";

var connectAP= "<% cur_connected_ap(); %>";
var connectAPArr = connectAP.split(';');

var wirelessList = "<% cur_wireless_ap(); %>";
var wirelessArr = wirelessList.split('&');
var smethod;
var sigimg= new Array("/images/sig0.gif","/images/sig1.gif","/images/sig2.gif","/images/sig3.gif","/images/sig4.gif","/images/sig5.gif");

function refresh_wireless()
{
	document.getElementById("List").innerHTML = "<table align=center width=90% border=0><tr><td>wait...</td></tr></table>";
	location="scan_wireless.asp";
}


function tailCell(text,func,name)
{
	return "<INPUT class=actbutton type=button name="+name+" value="+text+" onclick="+func+">&nbsp;";
}

function CloseThisWindow()
{
	window.close();
}

function SelectAP(idx)
{
	if ( startIndex !=-1 )
		eval("document.frmSetup.check"+startIndex+".checked = false");
	eval("document.frmSetup.check"+idx+".checked = true");
	startIndex = idx;
}


function ShowTable()
{
	var st,img, nn, as,ae, chkstr, m;
	
	m = "<table align=center width=100% border=0>";
		
	if (wirelessArr[0] == '')
		m += "<tr><td>"+share.cannotfoundap+" !!!</td></tr>";
	else
	{
		wirelessArr.sort(function(a,b){var elem1 = a.split(';');var elem2 = b.split(';');return elem2[6] - elem1[6];});
		
		for(var i=0; i<(wirelessArr.length); i++)
		{
		var elem = wirelessArr[i].split(';');
		if ( elem.length < 9 ) continue;

		m += "<tr><td><img src=/images/wr.gif border=0></td>";
		m += "<td>" + elem[3] + "<br>[ " + elem[1] + " ]</td>";
		if ( elem[8] == "off" )
			m += "<td>"+share.nosecurityap+"</td>";
		else
		{
			if ( elem.length==11)
				m += "<td><img src=/images/lock.gif border=0> "+elem[9]+"</td>";
			else
				m += "<td><img src=/images/lock.gif border=0> WEP</td>";
		}
		
		m += "<td>" + elem[5] + "</td>"; // channel
		
		var show_txt = elem[6]+"%";
		
		
		if ( elem[7]==0 ) 
		{
			show_txt=share.signalpower;
			t = 0;
		}
		else
		{
				t =  parseInt(elem[6]*6 / elem[7]);
		}
		
		if ( t < 0 ) t = 0;
		if ( t > 5 ) t = 5;
		m += "<td><img src=" + sigimg[t] + " border=0>&nbsp;"+show_txt+"</td>";
		if ( curSelectBssid!="" && curSelectBssid==elem[1] )  { startIndex = i; chkstr = "checked"; }
		else chkstr = "";
		m += "<td><input type=checkbox name=check"+i+" onclick=SelectAP("+i+") " + chkstr + "></td>";	
		m += "</tr>";
		}
	}
	
	m += "</table>";
	document.getElementById("List").innerHTML = m;
}


function init(f)
{
	if(typeof(opener.document.frmSetup.wls_ssid) != 'undefined')
		curSelect=opener.document.frmSetup.wls_ssid.value;
	
	if(typeof(opener.document.frmSetup.ApCliSsid) != 'undefined')
		curSelect=opener.document.frmSetup.ApCliSsid.value;
	
	if(typeof(opener.document.frmSetup.ApCliBssid) != 'undefined')
		curSelectBssid=opener.document.frmSetup.ApCliBssid.value;
			
	if ( curSelect == "" )
		 curSelect = connectAPArr[0];
		 
	ShowTable();

}

function SubmitTable()
{
	if ( startIndex != -1 )
	{
		var elem = wirelessArr[startIndex].split(';');
		if(typeof(opener.document.frmSetup.wl_hide_selectap) != 'undefined')
			opener.document.frmSetup.wl_hide_selectap.value = wirelessArr[startIndex];
			
	}	
	if(typeof(opener.document.frmSetup.remoteap_ssid) != 'undefined')
		opener.document.frmSetup.remoteap_ssid.value = elem[3];
		
	if (opener.document.getElementById("curAPName") != 'undefined')
		opener.document.getElementById("curAPName").style.display = "none";
	
	if(typeof(opener.document.frmSetup.ApCliSsid) != 'undefined')
		opener.document.frmSetup.ApCliSsid.value = elem[3];
		
	if(typeof(opener.document.frmSetup.ApCliBssid) != 'undefined')
		opener.document.frmSetup.ApCliBssid.value = elem[1];
		
	if ( typeof(opener.document.frmSetup.ApCliChannel) != 'undefined')
		opener.document.frmSetup.ApCliChannel.value = elem[5].substring(8);  // "Channel 1"
	
	if ( typeof(opener.document.frmSetup.ApCliAuthMode) != 'undefined') 
	{
			var t = elem[9].split("/");
			if ( t.length == 2 )
			{
				opener.document.frmSetup.ApCliAuthMode.value=t[0];
				
				if ( t[1]=="TKIP" )
					opener.document.frmSetup.ApCliWPAEncrypType[0].checked=1;
				else if ( t[1]=="AES" )
					opener.document.frmSetup.ApCliWPAEncrypType[1].checked=1;
				else
					opener.document.frmSetup.ApCliWPAEncrypType[2].checked=1;
				
				opener.document.frmSetup.ApCliWPAPSK.value="";
				
				
			}
			else if ( elem[9]=="WEP" )
			{
					opener.document.frmSetup.ApCliAuthMode.selectedIndex = 1;
					opener.document.frmSetup.ApCliEncrypType.selectedIndex = 1;
					opener.document.frmSetup.ApCliKey1Str.value="";
					
			}
			else
			{
					opener.document.frmSetup.ApCliAuthMode.selectedIndex = 0;
					opener.document.frmSetup.ApCliEncrypType.value = 'NONE';
			}
			window.opener.selAuth(opener.document.frmSetup);	
			window.opener.selWep(opener.document.frmSetup);	
			
			if ( t.length == 2 )
				opener.document.frmSetup.ApCliWPAPSK.focus();
			else if ( elem[9]=="WEP" )
				opener.document.frmSetup.ApCliKey1Str.focus();
	}
	
	if ( typeof(opener.document.frmSetup.AuthMode) != 'undefined') 
	{
			var t = elem[9].split("/");
			if ( t.length == 2 )
			{
				opener.document.frmSetup.AuthMode.value=t[0];
				
				if ( t[1]=="TKIP" )
					opener.document.frmSetup.WPAEncrypType[0].checked=1;
				else if ( t[1]=="AES" )
					opener.document.frmSetup.WPAEncrypType[1].checked=1;
				else
					opener.document.frmSetup.WPAEncrypType[2].checked=1;
				
				opener.document.frmSetup.WPAPSK1.value="";
				
				
			}
			else if ( elem[9]=="WEP" )
			{
					opener.document.frmSetup.AuthMode.selectedIndex = 1;
					opener.document.frmSetup.EncrypType.selectedIndex = 1;
					opener.document.frmSetup.Key1Str1.value="";
					
			}
			else
			{
					opener.document.frmSetup.AuthMode.selectedIndex = 0;
					opener.document.frmSetup.EncrypType.value = 'NONE';
			}
			window.opener.selAuth(opener.document.frmSetup);	
			window.opener.selWep(opener.document.frmSetup);	
			
			if ( t.length == 2 )
				opener.document.frmSetup.WPAPSK1.focus();
			else if ( elem[9]=="WEP" )
				opener.document.frmSetup.Key1Str1.focus();
	}
	window.close();
}

</script>
  </head>

<body onload=init(document.frmSetup)>
<form name=frmSetup method=post action=apply.cgi>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">		
<table align=center width=100%>

<tr align=right><td>
<script>
	var __refresh =tailCell( share.sbuttonrefres, "refresh_wireless()" );
	var __cnt = tailCell( share.sbuttonconnect, "SubmitTable()" );
  var __cls = tailCell( share.sbuttonclos, "CloseThisWindow()" );
	
	var	m =__refresh+"&nbsp;"+__cnt+"&nbsp;"+__cls;
	document.write(m);
	</script>
</table>

<div id=List></div>


</form>

</body>
</html>