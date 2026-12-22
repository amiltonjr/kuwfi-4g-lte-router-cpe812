// depend diag.js updatevar.js
/*
=== auto inform in index.asp ======
var routerNeedUpdate = parseInt("<% nvram_get("router_firmware_needupdate"); %>");
var routerNewVersion = "<% nvram_get("ol_router_version"); %>";

if ( routerNeedUpdate == 1 )
{
	StopTheClock_status();
	openNewFirmwareVersionWindow( share.note, share.firmwarerouternewone, routerNewVersion );
}

=== manual check by button in st_firmware.asp ======
function checkversion()
{
	checkversionWindow(share.note, share.firmwarecheckwait);
}

<INPUT class=bigbutton type=button value=checkonlinefirmware onclick=checkversion() >
*/

var otadTimerID;
var runsec = 1800;

function closeOnlinefirmwareDiag( )
{
	clearTimeout(otadTimerID);
	closeDiag();
}

function waitfordone()
{
	runsec = runsec - 1;
	if( runsec > 0 )
	{
		document.getElementById("firmwareaction").innerHTML= share.firmwarewait + runsec +  ' ' + share.seconds;
		otadTimerID = setTimeout('waitfordone();',1000);  
	}
}

function start_upgrade()
{
	document.getElementById("olfirmbutton").disabled = true;
	document.getElementById('checksecs').innerHTML = '<font color=red>' + share.firmwareuploadfilemess2 +'</font>';
	document.getElementById("firmwareaction").innerHTML = share.firmwarewait + runsec +  ' ' + share.seconds;
	otadTimerID = setTimeout('waitfordone();', 1000);
}

function dlupgrade()
{
	var hid = document.frmSetup;

	
	if (confirm(share.firmwarealerupgrademess1))
	{
		hid.upgradetype.value="router";
		hid.enctype="text/plain";
		hid.action="updateOnlineFirmware.cgi";
		hid.method="post";
		runsec = 40;
		hid.submit();
		
		start_upgrade();
	}
	else
		closeOnlinefirmwareDiag();
}

function show_dlfirmwarestatus( allsize, curdownsize, status, chkver_status )
{
	var m, button="";
	var percent;

	if ( chkver_status == 3 )
	{
		m = '<font color=red>';
		m += share.firmwaredownfailed;
		m += '</font>';
		document.getElementById("checksecs").innerHTML="";
		document.getElementById("firmwareaction").innerHTML=m;
		runsec = 0;
		return;
	} 

	if ( status == 2 )
	{
		percent = parseInt((curdownsize*100)/allsize);
		m = '<span class=Barspan>(' + curdownsize + "/" + allsize + ")  " + percent +'%</span>';
		m += '<div class=Bar>';
    		m += '<div style="width: '+percent+'%;">';
    		m += '</div></div>';
		document.getElementById("firmwareaction").innerHTML=m;
	}
	else if ( status == 0 )
	{
		m = '<font color=blue>';
		m += share.firmwarewaitdl;
		m += '</font>';	
		document.getElementById("firmwareaction").innerHTML=m;
	}
	else if ( status == 1 )
	{
		m = '<font color=blue>';
		m += share.firmwaredownsuccess;
		m += '</font>';
		document.getElementById("checksecs").innerHTML=m;
		button='<input type="button" value=' + share.upgrade + ' onclick="dlupgrade();">';
		document.getElementById("firmwareaction").innerHTML=button;
		runsec = 0;	
	}
	else if ( status == 3 )
	{
		m = '<font color=red>';
		m += share.firmwaredownfailed;
		m += '</font>';
		document.getElementById("checksecs").innerHTML=m;
		document.getElementById("firmwareaction").innerHTML="";
		runsec = 0;
	} 
} 

function updateDownloadStatus() 
{
	if (http_request.readyState == 4) 
	{
		if (http_request.status == 200) 
		{
			var all_str = new Array();

			all_str = http_request.responseText.split("\n");
			if ( all_str.length <4 ) return;

			show_dlfirmwarestatus(parseInt(all_str[0]), parseInt(all_str[1]), parseInt(all_str[2]), parseInt(all_str[3]));
		} 
	}
}


function checkDownloadResult()
{
	runsec --;
	if ( runsec <= 0 )
	{
		clearTimeout(otadTimerID);
		document.getElementById('olfirmbutton').value=share.close;
	}
	else
	{
		otadTimerID = setTimeout('checkDownloadResult()', 1000);
		document.getElementById('checksecs').innerHTML= share.firmwarewait + runsec +  ' ' + share.seconds;
		if ( runsec == 1799 ) document.getElementById('olfirmbutton').value=share.stop;		
		if ( runsec < 1798 )
		{
			
			makeRequestDefineChangeFunc("updateNvram.cgi", "ol_router_firmware_size&_tmpDlOnlineFileSize&dl_router_firmware&_tmpCheckVersionStatus", updateDownloadStatus );
		}
	}
}

function dlandupdate()
{
	var m;

	makeRequestDefineChangeFunc("checkOnlineFirmware.cgi", "olfm_download_router", updateDownloadStatus);
	document.getElementById("checksecs").innerHTML=share.firmwaredownloading;
	document.getElementById("firmwareaction").innerHTML="";
	runsec = 1800;
	otadTimerID = setTimeout('checkDownloadResult()', 1000);
}

function openNewFirmwareVersionWindow( head, msg, version )
{
	var flow = '<div style="background:#2481D1;width:410;height:24px;text-align:center;font-weight:bold;font-size:14px;FONT-FAMILY:verdana;color:white">' + head + '</div>'
       + '<div style="margin:15px 5px 2px 5px;width:406; word-wrap:break-word; word-break:normal;height:104px;text-align:center;FONT-FAMILY:verdana;font-weight:bold;font-size:12px;">' + msg 
       + '<br><br><div id=checksecs style="text-align:center;"></div><br><div id=firmwareaction style="text-align:center;"></div></div>'
       + '<div style="margin:3px 3px 0px 3px;"><hr></div>'
       + '<div><input id=olfirmbutton type="button" style="width:80px" value=' + share.stop +' onclick="closeOnlinefirmwareDiag();"></div>';

	var m = '<font color=red>';
	m += share.firmwareolnewversion;
	m += '&nbsp';
	m += version;
	button = '<input type="button" value=' + share.download + ' onclick="dlandupdate();">';
	
	showDiag( 410, 192, flow, 1 );
 
	document.getElementById("checksecs").innerHTML=m;
	document.getElementById("firmwareaction").innerHTML=button;

}

// Manual click 'Check new firmware' button

function show_olfirmwarestat( needupdate, version, status )
{
	var m, button="";

	if ( status == 1 || status == 3 )
	{	
		runsec = 0;
	}
	else if ( status == 2 && runsec )
		return;

	if ( needupdate == 1 && version != "")
	{
		m = '<font color=red>';
		m += share.firmwareolnewversion;
		m += '&nbsp';
		m += version;
		button = '<input type="button" value=' + share.download + ' onclick="dlandupdate();">';
	}
	else if ( needupdate == 0 && version != "" )
	{
		m = '<font color=blue>';
		m += share.firmwarenonewversion;
		//m += '&nbsp';
		//m += version;	
	}
	else 
	{
		m = '<font color=red>';
		m += share.firmwareolnotgetversion;
	}
	m += '</font>';

	document.getElementById("checksecs").innerHTML=m;
	if ( button !="" )
		document.getElementById("firmwareaction").innerHTML=button;
} 

function updateCheckVersion( )
{
	if (http_request.readyState == 4) 
	{
		if (http_request.status == 200) 
		{
			var all_str = new Array();

			all_str = http_request.responseText.split("\n");
			if ( all_str.length <3 ) return;
			
			show_olfirmwarestat(parseInt(all_str[0]), all_str[1], parseInt(all_str[2]));
		} 
	}
}

function checkolfirmwareResult()
{
	runsec --;
	if ( runsec <= 0 )
	{
		clearTimeout(otadTimerID);
		document.getElementById('checksecs').innerHTML= share.firmwaregetresult;
		document.getElementById('olfirmbutton').value=share.close;
		makeRequestDefineChangeFunc("updateNvram.cgi", "router_firmware_needupdate&ol_router_version&_tmpCheckVersionStatus", updateCheckVersion);
	}
	else
	{
		otadTimerID = setTimeout('checkolfirmwareResult()', 1000);
		document.getElementById('checksecs').innerHTML= share.firmwarewait + runsec +  ' ' + share.seconds;
		makeRequestDefineChangeFunc("updateNvram.cgi", "router_firmware_needupdate&ol_router_version&_tmpCheckVersionStatus", updateCheckVersion);
	}
}

function checkversionWindow( head, msg )
{
	var flow = '<div style="background:#2481D1;width:410;height:24px;text-align:center;font-weight:bold;font-size:14px;FONT-FAMILY:verdana;color:white">' + head + '</div>'
       + '<div style="margin:15px 5px 2px 5px;width:406; word-wrap:break-word; word-break:normal;height:104px;text-align:center;FONT-FAMILY:verdana;font-weight:bold;font-size:12px;">' + msg 
       + '<br><br><div id=checksecs style="text-align:center;"></div><br><div id=firmwareaction style="text-align:center;"></div></div>'
       + '<div style="margin:3px 3px 0px 3px;"><hr></div>'
       + '<div><input id=olfirmbutton type="button" style="width:80px" value=' + share.stop + ' onclick="closeOnlinefirmwareDiag();"></div>';

	showDiag( 410, 192, flow, 1 ); 
	runsec=20;
	makeRequestDefineChangeFunc("checkOnlineFirmware.cgi", "router", updateCheckVersion);
	document.getElementById('checksecs').innerHTML=  share.firmwarewait + runsec + ' ' + share.seconds;
	otadTimerID = setTimeout('checkolfirmwareResult()', 1000);
}



