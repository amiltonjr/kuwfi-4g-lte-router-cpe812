<html>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/updatevar.js></SCRIPT>
<SCRIPT>

var conType=new Array(share.statusstaticip, share.statusdynamicip, share.statustransparentbridging,share.statuspppoe, share.statusindexwl3g, share.statuswifistaticip, share.statuswifidynamicip,share.statusapclientstaticip,share.statusapclientdynamicip, share.statuswifipppoeip, share.statusapclientpppoeip);
var state=new Array(share.disable, share.enable);
var conStat=new Array(share.statusdisconnected, share.statusconnectionsuccessful, share.statusconnecting, share.statusdisconnected, share.statusnotauthenticated, share.statusauthenticated,share.statusauthenticating);
var workType=new Array(share.stmode_3grouter,share.stmode_router,share.stmode_AP,share.stmode_wifi_client,share.stmode_ap_client,share.stmode_wifi_repeater,share.stmode_smarter);
var cableDSL=<% nvram_get("wan_conn_status"); %>;
var simStat=new Array(share.simstatusvalid,share.simstatusnotexist);
var cur3gStat=new Array(share.cur3gservice0,share.cur3gservice1,share.cur3gservice2,share.cur3gservice4);

var wanIP="<% nvram_get("wan_ipaddr");%>" ;
var subMask="<% nvram_get("wan_netmask"); %>" ;
var gateWay="<% nvram_get("wan_gateway"); %>" ;
var conntime=<% nvram_get("wan_conn_time"); %>;
var conTypeIdx;
var wan_proto="<% nvram_get("wan_proto"); %>" ;
conTypeIdx = wan_proto;
var ipAddr="<% nvram_get("lan_ipaddr"); %>" ;
var gateSubMsk="<% nvram_get("lan_netmask"); %>";
var dhcpServer="<% nvram_get("dhcp_server_enable"); %>";

var run_code_ver="<% nvram_get("software_version"); %>";
var boot_code_ver="<% nvram_get("boot_version"); %>";
var hw_ver="<% nvram_get("hardware_version"); %>";
//var lan_mac="<% nvram_get("lan_hwaddr"); %>";
var wan_mac="<% nvram_get("wan_hwaddr"); %>";
var cln_en = "<% nvram_get("mac_clone_enable"); %>";
var wan_defmac = "<% nvram_get("wan_def_hwaddr"); %>";
var lan_cln_en = <% nvram_get("lan_clone_enable"); %>
var lan_defmac = "<% nvram_get("lan_def_hwaddr"); %>";
var lan_mac = "<% show_cur_lanmac(""); %>";
var battery = "<% nvram_get("battery"); %>";
var backup4g= "<% nvram_get("backup4g_network"); %>";
var wancheckmode = "<% nvram_get("wan_check_mode"); %>";

var keep_time="<% wan_keep_time(""); %>";

var clients="<% nvram_get("sys_online_user"); %>";
var uptime="<% nvram_get("sys_time"); %>";
var rmtime="<% dhcp_lease_time(""); %>";
var dns1="<% nvram_get( "cur_wan_dns1"); %>";
var dns2="<% nvram_get( "cur_wan_dns2"); %>";
var dnsEn=<% nvram_get("wan_dns_enable"); %>;

var pptpIp="<% nvram_get("wan_pptp_ipaddr"); %>";
var pptpNm="<% nvram_get("wan_pptp_netmask"); %>";
var pptpServer="<% nvram_get("wan_pptp_server"); %>";

var sData="<% sys_current_time(""); %>";

var usbaction="<% nvram_get("hotplug_action"); %>";
var usbmodname="<% nvram_get("hotplug_modname"); %>";
var usbpid="<% nvram_get("hotplug_pid"); %>"; 
var usbvid="<% nvram_get("hotplug_vid"); %>";
var usbmanufacturer="<% show_usb_manufacturer(""); %>";
var usbproduct="<% show_usb_product(""); %>";
/*
if ( usbvid=="2c7c" && usbpid=="125" )
{
	usbmanufacturer="Quectel";
	usbproduct="EC25-EUX";
}*/

var usbmodalias="<%  nvram_get("hotplug_modalias"); %>";
var usbsupport="<%  nvram_get("hotplug_support"); %>";
<% runtime_var(); %>

var connectAP= "<% cur_connected_ap(); %>";
var connectAPArr = connectAP.split(';');

var autotype_3g = "<% nvram_get("hotplug_3gtype"); %>";
var auto_3g = "<% nvram_get("auto_sel3g"); %>";
var mantype_3g = parseInt("<% nvram_get("ISP_3g"); %>");
var operatorName="<% nvram_get("current_3g_opt");%>";
var wantype ="<% nvram_get("current_3g_type ");%>";

var modem_embbed = parseInt("<% nvram_get("modem_embbed"); %>");
var dial_uart =  parseInt("<% nvram_get("selectdail_uart"); %>");
var apclienable = parseInt("<% nvram_get("ApClientBridgeEnable"); %>");


var vpn_type="<% nvram_get("vpn_type"); %>";
var vpn_pptp_enable="<% nvram_get("vpn_pptp_enable"); %>";
var vpn_pptp_connect="<% nvram_get("vpn_pptp_connect"); %>";
var vpn_pptp_server="<% nvram_get("vpn_pptp_server"); %>";
var vpn_l2tp_enable="<% nvram_get("vpn_l2tp_enable"); %>";
var vpn_l2tp_connect="<% nvram_get("vpn_l2tp_connect"); %>";
var vpn_l2tp_server="<% nvram_get("vpn_l2tp_server"); %>";
var vpn_ip="<% nvram_get("vpn_ip"); %>";
var vpn_dstip="<% nvram_get("vpn_dstip"); %>";
var vpn_dns1="<% nvram_get("vpn_dns1"); %>";
var vpn_dns2="<% nvram_get("vpn_dns2"); %>";
var ati ="<% nvram_get("device_3gati"); %>";

var in3GEn="<% nvram_get("internel3GEn"); %>";

if ( in3GEn==0 )
	ati = "<font color=red>External USB Modem Mode!!!</font>";

if ( wan_proto=="1" || wan_proto=="8" || wan_proto=="6" ) // static
{
 dns1="<% nvram_get( "wan_dns1"); %>";
 dns2="<% nvram_get( "wan_dns2"); %>";
}


function submitF(f,idx) 
{   
   if ( idx == 1 )
   {
   	 f.submit_type.value="release";  	
   }
   else if ( idx == 2 )
   {
   	f.submit_type.value="renew"; 
   }
   else if ( idx == 3 )
   {
   	if (conTypeIdx == 4)
   		f.submit_type.value="connect_ppp";
   	else if (conTypeIdx == 5)
   		f.submit_type.value="connect_3g"; 
   }
   else if ( idx == 4 )
   {
   	if (conTypeIdx == 4)
   		f.submit_type.value="disconnect_ppp";
   	else if (conTypeIdx == 5)
   		f.submit_type.value="disconnect_3g";
   }
   else if ( idx == 5 )
   {
	f.submit_type.value="disconnect_vpn_pptp";
   }
   else if ( idx == 6 )
   {
   	f.submit_type.value="connect_vpn_pptp";
   }
   else if ( idx == 7 )
   {
	f.submit_type.value="disconnect_vpn_l2tp";
   }
   else if ( idx == 8 )
   {
   	f.submit_type.value="connect_vpn_l2tp";
   }
  f.submit_button.value = "index";
  f.change_action.value = "gozila_cgi";
  f.submit();  
}

function ShowATI()
{
	var allati_str = new Array();

	if ( ati == "" )
		document.write( "<font color=red>" + share.statuscheckusb + "</font>" );
	else		
	{
		allati_str = ati.split(";");
		if ( allati_str.length )
		{
			for(i=0; i<allati_str.length; i++ )
			{
				document.write( allati_str[i] );
				if ( i != allati_str.length-1) document.write( "<br>" );
			}
		}
		else
			document.write( ati );
	}
}

function init(f)
{
	if (conTypeIdx != 1 && conTypeIdx != 3)
    	{
		if (cableDSL == 1)
		{
			f.rlease.disabled = false;
			f.rnew.disabled = true;
		}
		else
		{
			f.rlease.disabled = true;
			f.rnew.disabled = false;
			wanIP="0.0.0.0" ;
			subMask="0.0.0.0" ;
			gateWay="0.0.0.0" ;
		}
    	}

	if ( in3GEn == 0 )
	{
		HiddenDocumentId("usb_device");
		HiddenDocumentId("usb_device_notfound");
		HiddenDocumentId("usb_device_notsupported");
		ShowDocumentId("modem_ati");
	}
	else
	{
		if ( dial_uart != 0 || modem_embbed !=0 )
		{
			HiddenDocumentId("usb_device");
			HiddenDocumentId("usb_device_notfound");
			HiddenDocumentId("usb_device_notsupported");

			ShowDocumentId("modem_ati");
		}
		else
		{
    			if ( usbaction != "remove" && usbaction != "" && usbpid !="" && usbvid !="" )
    			{
				ShowDocumentId("usb_device");
    			}
    			else
    			{
				ShowDocumentId("usb_device_notfound");
    			}	
    
    			if ( usbsupport == "not_supported" && usbaction != "remove" )
    			{
				ShowDocumentId("usb_device_notsupported");
    			}
    		}
	}
	if (basemode == '2'  )
	{
		HiddenDocumentId("wan_info_t");
	}
		
}


function DisplayHead()
{
	RenderHeadShell("<form name='frmSetup' method='get' action='apply.cgi'>");
}

function ShowUSBType()
{
	if ( usbsupport == "supported" )
	{
		if ( usbmodname == "usb-storage" )
			document.write( share.statusindexusbdisk );
		else if ( usbmodname == "usbserial" )
			document.write( share.statusindexusbserial );
		else if ( usbmodname == "hci_usb" )
			document.write(share.statusindexusbbluetooth );
		else if ( usbmodname == "printer" )  
			document.write( share.statusindexusbprinter);
		else
			document.write(share.statusindexusb3g);
	}
	else
		document.write(share.statusindexusbunsupport );
}


function getCurIndexUrl ( )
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

	url = "http://" + ipAddr + ":" + httpport + "/" + "index.asp";

	return url;
	
}

function refresh()
{
	//location="index.asp";
	location = getCurIndexUrl();
}


function getrefresh()
{
	var url = getCurIndexUrl();

	if ( (wanIP=='0.0.0.0' || gateWay=='0.0.0.0') && basemode != 2 ) // AP
	{
		if (cableDSL==0 && (conTypeIdx==4 || conTypeIdx==5) )
		{
			return ('<META http-equiv=refresh content=15 url=' + url + '>');
		}
		else if (cableDSL==1 && (conTypeIdx==4 || conTypeIdx==5) )
		{
			return ('<META http-equiv=refresh content=15 url=' + url + '>');
		}
		else
		{
			return ('<META http-equiv=refresh content=15 url=' + url + '>');
		}
	}
	else if ((vpn_type=="PPTP" && vpn_pptp_enable=="1") || (vpn_type=="L2TP" && vpn_l2tp_enable=="1"))
		return ('<META http-equiv=refresh content=15 url=' + url + '>');
	return("");
}

function getFloat(num)
{
  var num = parseFloat(num);
  if(isNaN(num))num = 0;
  return num;
}

function getInt(num)
{
  return parseInt(getFloat(num));
}

function updateclientstatusHTML(str)
{
	var all_str = new Array();
	
	all_str = str.split("\n");
	
 	LinkQuality_percent = all_str[0];
 	LinkQuality_dbm = all_str[1];
 	
 	NoiseLevel_percent = all_str[2];
 	NoiseLevel_dbm = all_str[3];
 	
 	LinkTxRate = all_str[4];
 	LinkRxRate = all_str[5];
 	TxRate = all_str[6];
 	RxRate = all_str[7];
 	
 	connectAPArr = all_str[8].split(';');
 	
 	if ( connectAPArr[0] == "" )
 	{
		m = share.statusdisconnected;
		HiddenDocumentId("sigquality_show");
		HiddenDocumentId("siglevel_show");		
		HiddenDocumentId("txlinkrate_show");
		HiddenDocumentId("rxlinkrate_show");
		HiddenDocumentId("txrate_show");
		HiddenDocumentId("rxrate_show");
 	}
 	else
 	{
 		m = '<font color=red>'+ share.statusconnectionsuccessful+" \"" + connectAPArr[0]+"\" " + "<br>[" + connectAPArr[2] + "]</font>";
 		
 		ShowDocumentId( "sigquality_show" );
 		ShowDocumentId( "siglevel_show" );
 		ShowDocumentId("txlinkrate_show" );
 		ShowDocumentId("rxlinkrate_show" );
 		ShowDocumentId("txrate_show" );
 		ShowDocumentId("rxrate_show" );
 	}
 	
 	show_id_value("curAPName" , m, "" );
	show_signal_strength('wlan0_signal_percentbar', 1*LinkQuality_percent,  1*LinkQuality_percent);
	show_signal( 'wlan0_signal_percent', 1*LinkQuality_percent, '%' );
	
	show_signal_strength('wlan0_signal_dbmbar', ConvertRssiToSignalQuality(1*LinkQuality_dbm),  ConvertRssiToSignalQuality(1*LinkQuality_dbm) );
	show_signal( 'wlan0_signal_dbm', 1*LinkQuality_dbm, ' dBm' );
	
	show_id_value("wlan_rxrate", LinkRxRate, " Mbps" );
	show_id_value("wlan_txrate", LinkTxRate, " Mbps" );
	show_id_value("wlan_rxThroughput", RxRate, " Kbps" );
	show_id_value("wlan_txThroughput", TxRate, " Kbps" );
}

function updateclientstatus()
{
   makeRequest("updateCliStatus.cgi", "ra0");
}

update_timeout = 2;

function update_meter(name, val, max_val)
{
	var v = Math.floor(100 * val / max_val);
	if (v > 100) v = 100;
	var obj=document.getElementById(name)
	if(obj){
		obj.style.width=v+'%';
		obj.style.display="";
	}
}

function show_signal_strength(id, link, signal)
{
	update_meter(id,signal, 100);
}

function show_signal(id, signal, unit)
{
	var obj=document.getElementById(id)
	if(obj)
	{
		if(signal == 0)
			obj.innerHTML="";
		else
			obj.innerHTML=signal + unit;
	}
}

function show_id_value(id, value, unit)
{
	var obj = document.getElementById(id);
	
	if(obj){
		obj.innerHTML=value + unit;
	}
}


function ConvertRssiToSignalQuality( RSSI)
{
    var signal_quality;
    
    if (RSSI >= -50)
        signal_quality = 100;
    else if (RSSI >= -80)    // between -50 ~ -80dbm
        signal_quality = (24 + (RSSI + 80) * 2.6);
    else if (RSSI >= -90)   // between -80 ~ -90dbm
        signal_quality = ((RSSI + 90) * 2.6);
    else    // < -84 dbm
        signal_quality = 0;

    return signal_quality;
}

function getWirelessTxRx ( )
{
	m = "</font></div></td>";
	m += "<tr class=textCell id=txlinkrate_show>";
	m += "<td>" + share.statuswifitxlinkrate + "</td>";
	m += "<td id=wlan_txrate><% getStaLinkTxRate(); %> Mbps</td>";
	  
	m += "<tr class=textCell id=rxlinkrate_show>";
	m += "<td>" + share.statuswifirxlinkrate + "</td>";
	m += "<td id=wlan_rxrate><% getStaLinkRxRate(); %> Mbps</td>";
	  
	m += "<tr class=textCell id=txrate_show>";
	m += "<td>" + share.statuswifitxrate + "</td>";
	m += "<td id=wlan_txThroughput><% getStaTxThroughput(); %> Kbps</td>";
	  
	m += "<tr class=textCell id=rxrate_show>";
	m += "<td>" + share.statuswifirxrate + "</td>";
	m += "<td id=wlan_rxThroughput><% getStaRxThroughput(); %> Kbps</td>";	
	return m;
}

function getWirelessSignalBar( sigstr )
{
	var k1="Quality="; 
	var k2="Signal level:";
	var k3="Noise level:";
	var q=0,s=0,n=0,r="";
		
		
	t = sigstr.indexOf(k1);
		
	if ( t>= 0 )
		q = eval( sigstr.substring( t+k1.length, sigstr.indexOf("  ") ) )*100;
		
	t = sigstr.indexOf(k2);
	if ( t>= 0 )
		s = sigstr.substring( t+k2.length, sigstr.indexOf("dBm") );
		
	t = sigstr.indexOf(k3);
	if ( t>= 0 )
		n = sigstr.substring( t+k3.length, sigstr.lastIndexOf("dBm") );
		
	r = "";
		
	r += "<tr id=sigquality_show>"
	r += "<td>"+share.sigquality +"</td>";
	r += "<td>";
	r += "<span>";
	r += "<span class=percentborder>";
	r += "<div style='width: " + q + "%;' id=wlan0_signal_percentbar class=mainbar></div></span>&nbsp;";
	r += "<span style='width: 80px' id=wlan0_signal_percent>" + q + "%</span>";
	r += "</span></td>";
		
	r += "<tr id=siglevel_show>"
	r += "<td>" + share.siglevel + "</td>";
	r += "<td>";
	r += "<span>";
	r += "<span class=percentborder>";
	r += "<div style='width: " + ConvertRssiToSignalQuality(Number(s)) + "%;' id=wlan0_signal_dbmbar class=mainbar></div></span>&nbsp;";
	r += "<span style='width: 80px' id=wlan0_signal_dbm>"  + n + " dBm</span>";
	r += "</span></td>";
	
	return r;			
}

document.write(getrefresh());

</SCRIPT>

</head>
<body onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=submit_type>
<table width="100%" height=500 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top >
<TABLE width=100% border=0 cellPadding=0 cellSpacing=0 bgcolor=#FFFFFF><TBODY> 
<TR><td width=140 class=textCell>&nbsp;<td width=290 class=textCell>&nbsp;<td colspan=2 width=30% align=right>
<SCRIPT>
document.write("<INPUT class=mainbutton type=button   value="+share.sbuttonrefres+" onclick=refresh()>");
</SCRIPT>
<TR><TD colSpan=4 height=1><hr>
<script>
workmode = workType[basemode];
if ( backup4g =="1" && wancheckmode=="1" && wan_proto =="5" && basemode==1 )
	workmode += '</font><font color=red>(' + share.use4gbackup + ')</font>';

document.write("<TR><td width=140 class=textCell>"+share.deviceworkmode+"<td width=280 class=textCell><FONT color=blue>"+ workmode );
if ( battery != "" )
{
	var b;
	
	b = getFloat(battery) * 20;
	b = b > 100 ? 100:b;
		
	document.write("<tr><td width=140 class=textCell>"+share.battery+"<td><img id=bat>&nbsp;&nbsp;"+b+"%</td>");
	b = getFloat(battery) + 0.5; 
	show_bat_pic("bat",getInt(b));
}

if ( (basemode==2 && apclienable==1) || (basemode==6 && conTypeIdx >= 8 && conTypeIdx <= 11 ) )
{		
	m = "<tr class=textCell>";
	m += "<td>" + share.statuswificonnectstatus + "</td>";
	m += "<td><font color=red><div id=curAPName>";
	if ( connectAPArr[0]=="" )
	{
		m += share.statusdisconnected;
		m += getWirelessSignalBar( "" );
		m += getWirelessTxRx( );	
	}
	else
	{
		m += share.statusconnectionsuccessful+" \"" + connectAPArr[0]+"\" " + "<br>[" + connectAPArr[2] +  "]";
		if ( connectAPArr.length > 4 )
			m += getWirelessSignalBar( connectAPArr[4] );
		else
			m += getWirelessSignalBar( "" );
		m += getWirelessTxRx( );	
	}
	m += "</font></div></td>";
	document.write(m);
}
</script>
<TR><TD colSpan=4 id="wan_info_t">
<TABLE width=100% border=0 cellPadding=2 cellSpacing=0 bgcolor=#FFFFFF>
<TR><TD colspan=2>
<script>
var isptype;
if ( conTypeIdx == 5  )
{	
	if ( auto_3g == '1' )
	{
		if ( operatorName != "" )
		{
			if ( operatorName.toUpperCase() == "CHINA CMCC" )
				isptype = share.sele3g_isp_t;
			else if ( operatorName.toUpperCase() == "CHINA UNICOM" )
				isptype = share.sele3g_isp_w;
			else if ( operatorName.toUpperCase() == "CHINA TELECOM" ) 
				isptype = share.sele3g_isp_e;
			else
				isptype = operatorName
		}
		else
		{
			if ( autotype_3g == 'E' )
				isptype = share.sele3g_isp_e;
			else if ( autotype_3g == 'W' )
				isptype = share.sele3g_isp_w;
			else if ( autotype_3g == 'T' )
				isptype = share.sele3g_isp_t;
			else
				isptype = share.sele3g_isp_unknow;
		}
		document.write("<tr><td width=140 class=textCell>"+share.sele3g +"<td>" + share.sele3g_auto + "</td>" );
		document.write("<tr><td width=140 class=textCell>"+share.isp_3g_setup +"<td>" + isptype + "</td>" );
	}
	else 
	{
		if ( operatorName != "" )
		{
			if ( operatorName.toUpperCase() == "CHINA CMCC" )
				isptype = share.sele3g_isp_t;
			else if ( operatorName.toUpperCase() == "CHINA UNICOM" )
				isptype = share.sele3g_isp_w;
			else if ( operatorName.toUpperCase() == "CHINA TELECOM" ) 
				isptype = share.sele3g_isp_e;
			else
				isptype = operatorName
		}
		else
		{
			if ( mantype_3g == 3 )
				isptype = share.sele3g_isp_e;
			else if ( mantype_3g == 2 )
				isptype = share.sele3g_isp_w;
			else if ( mantype_3g == 1 )
				isptype = share.sele3g_isp_t;
			else
				isptype = share.isp_3g_userdefine;
		}

		document.write("<tr><td width=140 class=textCell>"+share.sele3g +"<td>" + share.sele3g_man + "</td>" );
		document.write("<tr><td width=140 class=textCell>"+share.isp_3g_setup +"<td>" + isptype + "</td>" );
	}
}

if ( conTypeIdx == 5 )
{
		var disp, per;
		sig = parseInt("<% nvram_get("csq_str"); %>");
		if ( sig == 99 ) disp =  "<font color=red>" + share.sigunknow + "</font>";
		else if ( sig >=0 && sig <= 31 )
		{
			per = getFloat (sig / 31) * 100;
			per = getInt(per);
			if ( per > 100 ) per = 100;
			disp = per + "%";
		}
		else if ( sig >31 && sig <= 100 )
		{
			per = getInt(sig);
			disp = per + "%";
		}
		else if ( sig >=100 && sig < 199 )
		{
			per = getInt(sig - 100);
			if ( per > 100 ) per = 100;
			disp = per + "%";
		}
		else disp =  "<font color=red>" + share.sigunknow + "</font>";
		
		sig2 = "<% nvram_get("hdrcsq_str"); %>";
		if ( sig2 != "" && isptype == share.sele3g_isp_e )
		{
			 if ( sig >=0 && sig <= 31 )
			 {
			 		db = 125 - parseInt((sig*50)/31);
			 		db = 0 - db;
			 		db += "dBm";
			 }
			 else db="";
			 	
			 signum = parseInt(sig2);
			 if ( signum == 0 ) disp2= "<font color=red>" + share.sigunknow + "</font>";
			 else if ( signum >= 105 ) disp2 = "100% -20dBm";
			 else if ( signum >= 90 && signum < 105 ) disp2 = " 80% -40dBm";
			 else if ( signum >= 75 && signum < 90 ) disp2 = " 60% -60dBm";	
			 else if ( signum >= 60 && signum < 75 ) disp2 = " 40% -80dBm";	
			 else if ( signum < 60 ) disp2 = "<10% -99dBm";	
			 disp += " " + db + " (1X)&nbsp;&nbsp;&nbsp;" + disp2 +" (EVDO)";	
		}
			
		document.write("<tr><td width=140 class=textCell>"+share.signal+"<td>" + disp + "</td>" );
		
		sim = "<% nvram_get("current_3g_sim"); %>";
		if ( sim != "" )
		{
			if ( sim == "1" ) 
				disp = "<font color=red>" + simStat[parseInt(sim)] + "</font>"; 
			else 
				disp = simStat[parseInt(sim)];
		}
		else
			disp =  "<font color=red>" + share.sigunknow + "</font>";
		document.write("<tr><td width=140 class=textCell>"+share.simstatusname+"<td>" + disp + "</td>" );
		
		service="<% nvram_get("current_3g_service"); %>";
		if ( service !="" )
		{ 
			disp = "";
			if ( service >= "0" && service <= "3" )
			{
				if ( service != "2" )
					disp = "<font color=red>";
				disp += cur3gStat[parseInt(service)];
				if ( service != "2" )
					disp = "</font>";
			}
			else
				disp =  "<font color=red>" + share.sigunknow + "</font>";
		}
		else
			disp =  "<font color=red>" + share.sigunknow + "</font>";
		document.write("<tr><td width=140 class=textCell>"+share.cur3gservicename+"<td>" + disp + "</td>" );	
		
		if ( wantype != "" )
			disp = wantype;
		else
			disp =  "<font color=red>" + share.sigunknow + "</font>";
		document.write("<tr><td width=140 class=textCell>"+share.cur3gtype+"<td>" + disp + "</td>" );	
		//document.write("<tr><td width=140 class=textCell>IMSI<td>"+ "<% nvram_get("cur_cimi_3g"); %>" + "</td>" );
 		document.write("<tr><td width=140 class=textCell>IMEI<td>"+ "<% nvram_get("at_display_str3"); %>" + "</td>" );
 
		var fen = "<% nvram_get("flux3g_enable"); %>";
		if ( fen == "1" )
		{

			var mused = parseFloat(Number("<% nvram_get("flux_monthused"); %>")/(1024*1024)).toFixed(2);
			var mlimit = Number("<% nvram_get("flux_monthlimit"); %>");
			var mfree = parseFloat(mlimit - mused).toFixed(2);
			var fluxAlarm = "<% nvram_get("flux_alarm"); %>";
			var flux = parseFloat(Number("<% nvram_get("flux_current"); %>")/(1024*1024)).toFixed(2);
			
			document.write("<TR><TD colSpan=4 height=1><hr>");
			document.write("<TR><TD colspan=2 class=titleCell><font color=blue><B>"+share.fluxstatus+":</B>");
			document.write("<TR><TD colSpan=4 height=1><TABLE width=100% border=0 cellPadding=2 cellSpacing=0 bgcolor=#FFFFFF>");
		
			document.write("<tr><td width=140 class=textCell>" + share.fluxstmonthused + "<td width=60>" + mused + "</td><td>M<td>" + "<% getFluxmonthDate(); %>" +"</td>");	
			document.write("<tr><td width=140 class=textCell>" + share.fluxstmonthfree + "<td>" + mfree + "</td><td colspan=2>M" );	
			if ( fluxAlarm == "1" )
				document.write("<tr><td width=140 class=textCell><font color=red>" + share.fluxoverflow + "</font></td><td colspan=2><font color=red>" + share.fluxoverflownote + "&nbsp;" + "<% nvram_get("flux_monthalarm"); %>" + "%</font></td>" );
			
			document.write("<tr><td width=140 class=textCell>" + share.fluxstmonthlimit + "<td>" + mlimit + "</td><td colspan=2>M" );	
			document.write("<tr><td width=140 class=textCell>" + share.fluxstdatefree + "<td>" + "<% nvram_get("flux_datefree"); %></td><td colspan=2>" + share.utilsday + "</td>" );	
		
			document.write("<tr><td width=140 class=textCell>" + share.fluxcurrent + "<td width=60>" + flux + "</td><td>M</td><td>" + "<% getFluxcurDate(); %>" +"</td>");	
			document.write("</table></td></tr>");
		}
}
</script>
<TR><TD colSpan=4 height=1><hr>
<TR><TD colspan=2 class=titleCell id="waninfo"><font color=blue>

<B><script type="text/javascript">Capture(share.statusindexwaninfo)</script>:</B>
<SCRIPT>
var tmpstatus = "";
tmpstatus =  conType[conTypeIdx-1];

if ( conTypeIdx ==4 || conTypeIdx==5 || conTypeIdx==10 || conTypeIdx==11 ) tmpstatus += '(' + conStat[cableDSL] + ')';

if (cableDSL == 0 && (conTypeIdx ==4 || conTypeIdx==5)  )
   	document.write("<TR><td width=140 class=textCell>"+share.statusindexwanconnectedtype+"<td width=280 class=textCell><FONT color=red>"+ tmpstatus );
else
	document.write("<TR><td width=140 class=textCell>"+share.statusindexwanconnectedtype+"<td width=280 class=textCell><FONT color=blue>"+ tmpstatus );

if (conTypeIdx==2 || conTypeIdx==7 || conTypeIdx==9) 
{
	document.write("<td width=11% class=textCell><input type=button class=cmdbutton value=" + share.sbuttonrelease +" name=rlease onclick=submitF(this.form,1);></td>");
	document.write("<td width=19% class=textCell><input type=button class=cmdbutton value=" + share.sbuttonrebew + " name=rnew onclick=submitF(this.form,2);></td>");
}
else if ( conTypeIdx==4 || conTypeIdx==5 || conTypeIdx==10 || conTypeIdx==11 )
{
	document.write ("<TD width=11% class=textCell><input type=button  class=cmdbutton value=" + share.sbuttonconnect + " name=rnew onclick=submitF(this.form,3);></TD>" );
	document.write ("<TD width=19% class=textCell><input type=button  class=cmdbutton value=" + share.sbuttondisconnect + " name=rlease onclick=submitF(this.form,4);>" );
}
else
	document.write("<td width=11% class=textCell><td width=19% class=textCell>");


if ( basemode==3 || basemode==4 )
{		
	m = "<tr class=textCell>";
	m += "<td>" + share.statuswificonnectstatus + "</td>";
	m += "<td><div id=curAPName><font color=red>";
	if ( connectAPArr[0]=="" )
	{
		m += share.statusdisconnected;
		m += getWirelessSignalBar( "" );
		m += getWirelessTxRx( );
	}
	else
	{
		m += share.statusconnectionsuccessful+" \"" + connectAPArr[0]+"\" ";
		if ( connectAPArr.length > 4 )
			m += getWirelessSignalBar( connectAPArr[4] );
		else
			m += getWirelessSignalBar( "" );
		m += getWirelessTxRx( );	
	}

	m += "</font></div></td>";
	
	document.write(m);
}
</SCRIPT>
	<TR><TD class=textCell id="wanipaddress"><script type="text/javascript">Capture(share.ipaddr)</script><TD height=20 class=textCell>
<SCRIPT>
	if ( conTypeIdx==4 && wanIP == '0.0.0.0')
	{
		document.write(pptpIp);

	}else document.write(wanIP);
</SCRIPT>
<TR><TD class=textCell id="wansubnetmask"><script type="text/javascript">Capture(share.subnetmask)</script><TD height=20 class=textCell><SCRIPT>document.write(subMask);</SCRIPT><TD colspan=2 class=textCell>&nbsp;
	<TR><TD class=textCell id="wangateway"><script type="text/javascript">Capture(share.statusindexwangateway)</script><TD height=20 class=textCell>
	<SCRIPT>document.write(gateWay);</SCRIPT>
	<TD colspan=2 class=textCell>&nbsp;<TR><TD class=textCell><script type="text/javascript">Capture(share.statusindexprimarydns)</script><TD height=20 class=textCell>
	<SCRIPT>
	if (wanIP == '0.0.0.0' || gateWay == '0.0.0.0' || dns1==ipAddr )
	{
	 	if ( dnsEn==0 ) dns1 = "0.0.0.0";
	}
	document.write(dns1);</SCRIPT><TD colspan=2 class=textCell>&nbsp;<TR><TD class=textCell><script type="text/javascript">Capture(share.statusindexsecondarydns)</script><TD height=20 class=textCell>
	<SCRIPT>
	if (wanIP == '0.0.0.0' || gateWay == '0.0.0.0' || dns2==ipAddr )
	{
	 	if ( dnsEn==0 ) dns2 = "0.0.0.0";
	}
	document.write(dns2);</SCRIPT><TD colspan=2 class=textCell>&nbsp; <SCRIPT> if ( conTypeIdx==2 )
   	    {
   	    	m = '<TR><TD class=textCell id=\"dhcpremainingtime\">'+share.statusindexdhcpremainingtime+'<TD class=textCell colspan=3>' + timeStr(rmtime);
   	    	document.write(m);
   	    }
   </SCRIPT><TR><TD class=textCell id="wanmacaddress"><script type="text/javascript">Capture(share.macaddress)</script><TD height=20 class=textCell>
   <SCRIPT>
   	if (cln_en == 1)
		document.write(wan_defmac);
	else
   		document.write(wan_mac);
   </SCRIPT>
   	<TD colspan=2 class=textCell>&nbsp;
   	<TR><TD class=textCell id="keeptime"><script type="text/javascript">Capture(share.statusindexkeeptime)</script><TD height=20 class=textCell>
   	<SCRIPT>document.write( timeStr(keep_time));
   	</SCRIPT>
</table></td></tr>   	
	<SCRIPT>
	if ( vpn_type=="PPTP" && vpn_pptp_enable=="1" )
	{
 		document.write ("<TR><TD colSpan=4 height=1>&nbsp;<hr>" );

   		document.write ("<TR><TD height=20 class=titleCell colspan=2 id='vpninfo'><font color=blue><B>");
		document.write (share.statusindexvpninfo +":</B>" );
   		document.write ("<TR><TD height=20 class=textCell id='vpntype'>");
		document.write ( share.vpntype + "<TD class=textCell colspan=3>" + vpn_type );
   		document.write ("<TR><TD height=20 class=textCell id='vpnstatus'>" + share.vpnstatus );
		document.write ("<TD class=textCell colspan=2><font color=blue>" + conStat[vpn_pptp_connect] );
   	
   		if(vpn_pptp_connect=="0")
		{
			document.write ("<TD width=20% class=textCell><input type=button  class=cmdbutton value=" + share.sbuttonconnect + " name=connect_vpn_pptp onclick=submitF(this.form,6);></TD>" );
		}
		else
   		{
			document.write ("<TD width=20% class=textCell><input type=button  class=cmdbutton value=" + share.sbuttondisconnect + " name=disconnect_vpn_pptp onclick=submitF(this.form,5);></TD>" );
   		}
   	
		if ( vpn_pptp_connect != "1" ) 
		{
			vpn_dstip = "";
			vpn_ip = "";
		}

   		document.write ("<TR><TD height=20 class=textCell id='vpnserver'>" +  share.vpnserver );
		document.write ("<TD class=textCell colspan=3>" +  vpn_pptp_server);
   		document.write ("<TR><TD height=20 class=textCell id='vpngateway'>" +  share.vpngateway );
		document.write ("<TD class=textCell colspan=3>" +  vpn_dstip);
   		document.write ("<TR><TD height=20 class=textCell id='vpnip'>" + share.vpnip);
		document.write ("<TD class=textCell colspan=3>" + vpn_ip);
   		document.write ("<TR><TD height=20 class=textCell id='vpndns1'>" + share.statusindexprimarydns);
		document.write ("<TD class=textCell colspan=3>" + vpn_dns1);
   		document.write ("<TR><TD height=20 class=textCell id='vpndns2'>" + share.statusindexsecondarydns);
		document.write ("<TD class=textCell colspan=3>" + vpn_dns2);
	}
	else if ( vpn_type=="L2TP" && vpn_l2tp_enable=="1" )
	{
 		document.write ("<TR><TD colSpan=4 height=1>&nbsp;<hr>" );

   		document.write ("<TR><TD height=20 class=titleCell colspan=2 id='vpninfo'><font color=blue><B>");
		document.write (share.statusindexvpninfo +":</B>" );
   		document.write ("<TR><TD height=20 class=textCell id='vpntype'>");
		document.write ( share.vpntype + "<TD class=textCell colspan=3>" + vpn_type );
   		document.write ("<TR><TD height=20 class=textCell id='vpnstatus'>" + share.vpnstatus );
		document.write ("<TD class=textCell colspan=2><font color=blue>" + conStat[vpn_l2tp_connect] );
   	
   		if(vpn_l2tp_connect=="0")
		{
			document.write ("<TD width=20% class=textCell><input type=button  class=cmdbutton value=" + share.sbuttonconnect + " name=connect_vpn_l2tp onclick=submitF(this.form,8);></TD>" );
		}
		else
   		{
			document.write ("<TD width=20% class=textCell><input type=button  class=cmdbutton value=" + share.sbuttondisconnect + " name=disconnect_vpn_l2tp onclick=submitF(this.form,7);></TD>" );
   		}
   	
		if ( vpn_l2tp_connect != "1" ) 
		{
			vpn_dstip = "";
			vpn_ip = "";
		}

   		document.write ("<TR><TD height=20 class=textCell id='vpnserver'>" +  share.vpnserver );
		document.write ("<TD class=textCell colspan=3>" +  vpn_l2tp_server);
   		document.write ("<TR><TD height=20 class=textCell id='vpngateway'>" +  share.vpngateway );
		document.write ("<TD class=textCell colspan=3>" +  vpn_dstip);
   		document.write ("<TR><TD height=20 class=textCell id='vpnip'>" + share.vpnip);
		document.write ("<TD class=textCell colspan=3>" + vpn_ip);
   		document.write ("<TR><TD height=20 class=textCell id='vpndns1'>" + share.statusindexprimarydns);
		document.write ("<TD class=textCell colspan=3>" + vpn_dns1);
   		document.write ("<TR><TD height=20 class=textCell id='vpndns2'>" + share.statusindexsecondarydns);
		document.write ("<TD class=textCell colspan=3>" + vpn_dns2);
	}
	</SCRIPT>
   <TR><TD colSpan=4 height=1>&nbsp;
   		<hr>
   	<TR><TD height=20 class=titleCell colspan=2 id="laninfo"><font color=blue><B><script type="text/javascript">Capture(share.statusindexlaninfo)</script>:</B>
   	<TR><TD height=20 class=textCell id="lanipaddress"><script type="text/javascript">Capture(share.ipaddr)</script><TD class=textCell colspan=3><SCRIPT>document.write(ipAddr)</SCRIPT>
   	<TR><TD height=20 class=textCell id="lansubnetmask"><script type="text/javascript">Capture(share.subnetmask)</script><TD class=textCell colspan=3><SCRIPT>document.write(gateSubMsk)</SCRIPT> 
   	<TR><TD height=20 class=textCell id="landhcpserver"><script type="text/javascript">Capture(share.statusindexdhcpserver)</script><TD colspan=3 class=textCell><span class=style1><font color=blue>
	<SCRIPT>
		if (basemode==2 ) dhcpServer=0;
		document.write(state[dhcpServer]);
	</SCRIPT>
	</span>
   	<TR><TD height=20 class=textCell id="lanmacaddress"><script type="text/javascript">Capture(share.macaddress)</script><TD class=textCell colspan=3>
	<SCRIPT>
	if (lan_cln_en == 1)
		document.write(lan_defmac);
	else
		document.write( lan_mac );
	</SCRIPT>
	<TR><TD colSpan=4 height=1>&nbsp;<hr>
	<TR><TD class=titleCell colspan=4><font color=blue><B><script type="text/javascript">Capture(share.statususbstatus);</script>:</B>
	<TR><TD colspan=4>
	<table id="usb_device_notfound" name="usb_device_notfound"  width=100% cellSpacing=0 cellPadding=2 border=0 style="display:none">
   	<TR><TR><TD width =140 class=textCell>&nbsp;&nbsp;<TD width=280 class=textCell colspan=3><font color=red><script type="text/javascript">Capture(share.statusnotfoundusb)</script></font>
   	</table>
	<table id="usb_device" name="usb_device"  width=100% cellSpacing=0 cellPadding=2 border=0 style="display:none">
   	<TR><TD width=140 class=textCell><script type="text/javascript">Capture(share.statususbname);</script><TD width=480 class=textCell colspan=3><SCRIPT>ShowUSBType();</SCRIPT>
   	<TR><TD class=textCell><script type="text/javascript">Capture(share.statususbmanufacturer);</script><TD class=textCell colspan=3><SCRIPT>document.write(usbmanufacturer)</SCRIPT> 
   	<TR><TD class=textCell><script type="text/javascript">Capture(share.statususbproduct);</script><TD colspan=3 class=textCell><SCRIPT>document.write(usbproduct)</SCRIPT>
   	<TR><TD class=textCell><script type="text/javascript">Capture(share.statususbvpid);</script><TD class=textCell colspan=3><SCRIPT>document.write(usbvid);</SCRIPT>/<SCRIPT>document.write(usbpid);</SCRIPT>
   	</table>
   	<table id="usb_device_notsupported" name="usb_device_notsupported"  width=100% cellSpacing=0 cellPadding=2 border=0 style="display:none">
   	</table>
	<table id="modem_ati" name="modem_ati"  width=100% cellSpacing=0 cellPadding=2 border=0 style="display:none">
	<TR><TD width=140 class=textCell><script type="text/javascript">Capture(share.statususbname);</script><TD width=280 class=textCell colspan=3><SCRIPT>ShowATI();</SCRIPT>   	
	</table>
   	</tr></td>
   	<TR><TD colSpan=4 height=1>&nbsp;
	<hr>
 <TR><TD class=textCell id="internettime"><font color=blue><B><script type="text/javascript">Capture(share.internettime)</script>:</b><TD class=textCell colspan=3><SCRIPT> document.write(sData);</SCRIPT></TABLE>
 </td>
</tr>
</table>	
<script>
DisplayHelp();
DisplayTail();
if ( basemode==2 || basemode==3 || basemode==4 || (basemode==6 && conTypeIdx >= 8 && conTypeIdx <= 11) )
{
	InitializeTimer_status(0);		
}
</script>
</body>
</html>
