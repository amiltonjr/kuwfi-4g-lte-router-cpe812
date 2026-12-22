<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT>
addCfg("WANT","WanConnection","8");
addCfg("wan_hostname","HostName","<% nvram_get("wan_hostname"); %>");
addCfg("ppp_username", "pppoeUName", "<% nvram_get("ppp_username"); %>" );
addCfg("ppp_passwd", "pppoePWD", "********" );
addCfg("ppp_service", "pppoeServerName", "<% nvram_get("ppp_service"); %>" );
addCfg("ppp_idletime","pppoeIdleTime", "<% nvram_get("ppp_idletime"); %>" );
addCfg("ppp_demand", "pppoeDOD", <% nvram_get("ppp_demand"); %>);
addCfg("ppp_mtu","pppMTU","<% nvram_get("ppp_mtu"); %>");
addCfg("wan_dns_enable","dnsEn","<% nvram_get("wan_dns_enable"); %>" );
addCfg("wan_dns1","dns1","<% nvram_get( "wan_dns1"); %>");
addCfg("wan_dns2","dns2","<% nvram_get( "wan_dns2"); %>");

addCfg("AuthMode","AuthMode","<% nvram_get("AuthMode"); %>" );
addCfg("EncrypType","EncrypType","<% nvram_get("EncrypType"); %>" );
addCfg("DefaultKeyID","DefaultKeyID","<% nvram_get("DefaultKeyID"); %>" );
addCfg("Key1Type","Key1Type","<% nvram_get("Key1Type"); %>" );
addCfg("Key2Type","Key2Type","<% nvram_get("Key2Type"); %>" );
addCfg("Key3Type","Key3Type","<% nvram_get("Key3Type"); %>" );
addCfg("Key4Type","Key4Type","<% nvram_get("Key4Type"); %>" );

addCfg("Key1Str1","Key1Str1","<% nvram_get("Key1Str1"); %>" );
addCfg("Key2Str1","Key2Str1","<% nvram_get("Key2Str1"); %>" );
addCfg("Key3Str1","Key3Str1","<% nvram_get("Key3Str1"); %>" );
addCfg("Key4Str1","Key4Str1","<% nvram_get("Key4Str1"); %>" );

addCfg("WPAPSK1","WPAPSK1","<% nvram_get("WPAPSK1"); %>" );
addCfg("WPAEncrypType","WPAEncrypType","<% nvram_get("WPAEncrypType"); %>" );
//addCfg("RekeyInterval","RekeyInterval","<% nvram_get("RekeyInterval"); %>" );

//addCfg("PMKCachePeriod","PMKCachePeriod","<% nvram_get("PMKCachePeriod"); %>" );
addCfg("PreAuth","PreAuth","<% nvram_get("PreAuth"); %>" );

addCfg("wl_wep_len", "wl_wep_len", "<% nvram_get("wl_wep_len"); %>");

//addCfg("RADIUS_Server","RADIUS_Server","<% nvram_get("RADIUS_Server"); %>" );
//addCfg("RADIUS_Port","RADIUS_Port","<% nvram_get("RADIUS_Port"); %>" );
//addCfg("RADIUS_Key","RADIUS_Key","<% nvram_get("RADIUS_Key"); %>" );
addCfg("session_timeout_interval","session_timeout_interval","<% nvram_get("session_timeout_interval"); %>" );
addCfg("idle_timeout_interval","idle_timeout_interval","<% nvram_get("idle_timeout_interval"); %>" );

<% runtime_var(); %>

var connectAP= "<% cur_connected_ap(); %>";
var connectAPArr = connectAP.split(';');

addCfg("remoteap_ssid","remoteap_ssid","<% nvram_get("remoteap_ssid"); %>" );




function pop_scanwin()
{
	
	if(window.WirelessWin && !window.WirelessWin.closed)
	{
		 window.WirelessWin.close();
	}
		
	WirelessWin = window.open('scan_wireless.asp',"",
            'width=650,height=400,toolbar=no,status=no,scrollbars=yes,resizable=no,menubar=no');

}

function init(f)
{
	cfg2Form(f);
	selAuth(f);
	selWep(f);
	changeKeyLen(f);
}

function selAuth(f)
{
	
	if ( (f.AuthMode.value == 'Disable' ) )
	{
		HiddenDocumentId("div_Enc");
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_WPA");
	}
	else if ( f.AuthMode.value == 'WEPAUTO' )
	{
		f.EncrypType.value="WEP";
		HiddenDocumentId("div_WPA");
		HiddenDocumentId("div_Enc");
		ShowDocumentId("div_WEP");
	}
	else if ( f.AuthMode.value == 'SHARED' || f.AuthMode.value == 'OPEN' )
	{
		HiddenDocumentId("div_WPA");
		ShowDocumentId("div_Enc");
		if (f.EncrypType.value == 'WEP')
		{
			ShowDocumentId("div_WEP");
		}				
	}
	else if (f.AuthMode.value == 'WPA' || f.AuthMode.value == 'WPA2' || f.AuthMode.value == 'WPA1WPA2' )
	{
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_Enc");
		ShowDocumentId("div_WPA");
		
		if ( f.AuthMode.value == 'WPA' )
		{
			f.WPAEncrypType[2].disabled=true;
		}
		else
			f.WPAEncrypType[2].disabled=false;
	}
	else if (f.AuthMode.value == 'WPAPSK' || f.AuthMode.value == 'WPA2PSK' || f.AuthMode.value == 'WPA1PSKWPA2PSK' )
	{
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_Enc");
		
		ShowDocumentId("div_WPA");
		
		
		if ( f.AuthMode.value == 'WPAPSK' )
		{
			f.WPAEncrypType[2].disabled=true;
		}
		else
			f.WPAEncrypType[2].disabled=false;
	}
}

function selWep(f)
{

	if (f.AuthMode.value == 'WPAPSK' || f.AuthMode.value == 'WPA2PSK' || f.AuthMode.value == 'WPA1PSKWPA2PSK' ) return;
	if (f.AuthMode.value == 'WPA' || f.AuthMode.value == 'WPA2' || f.AuthMode.value == 'WPA1WPA2' ) return;
	
	if (f.EncrypType.value == 'NONE')
	{
		HiddenDocumentId("div_WEP");
	}
	else  if (f.EncrypType.value == 'WEP')
	{
		ShowDocumentId("div_WEP");
	}
}


function check_hexvalue(hexstr, len)
{
		var i;
		var str = hexstr.value;
		
		if(str.length != len)
		{
			 alert(share.wlsecuralerkeylengtherr);
			 return false;
		}
		
		for(i=0;i<len; i++)
		{
				if(str.charAt(i) != '*')
						break;
		}
		if(i == (len -1))
				return true;
		
		for(i=0; i<len; i++) 
		{
    		if((str.charAt(i) >= '0' && str.charAt(i) <= '9') ||
					(str.charAt(i) >= 'a' && str.charAt(i) <= 'f') ||
					(str.charAt(i) >= 'A' && str.charAt(i) <= 'F') ||
					(str.charAt(i) =='*'))
					continue;
					alert(share.wlsecuralerkeywrong);
				return false;
 		}
		return true;
}

function check_wep(idx, len)
{
	if(idx.value.length != len)
	{
	    if(len==10||len==5)
		  alert(share.wlsecuralerkeylengtherr+share.wlsecuralerkeylengtherr1+len+";"+share.wlsecuralerkeylengtherr2+"5");
		else
		  alert(share.wlsecuralerkeylengtherr+share.wlsecuralerkeylengtherr1+"26;"+share.wlsecuralerkeylengtherr2+"13");
		return false;
	}
	if((len == 10) || (len == 26)) 
		return check_hexvalue(idx, len);
		
	return true;
}   

function setkeyvalue(idx, len)
{
	var i;
	
	idx.size = len;
	idx.maxLength = len;
	idx.value='';
	for(i=0;i<len;i++)
		idx.value += '*';
	   
}
function selKeyType(I)
{
	
	var v ;
	var n = 0;
	
	var f = document.frmSetup;
	var len = 0;
	

	v = I.selectedIndex;
	
	if (f.wl_wep_len[0].checked==true) //64bit
		len = 64;
	else if (f.wl_wep_len[1].checked==true)
		len = 128;
	else
		return;
	
	if (I.name == 'Key1Type')
		n = 1;
	else if (I.name == 'Key2Type')
		n = 2;
	else if (I.name == 'Key3Type')
		n = 3;
	else if (I.name == 'Key4Type')
		n = 4;
	else
		return;	
			
	if (v == 0) //HEX
	{
		if (len == 64)
		{
			if (n == 1)
				setkeyvalue(f.Key1Str1, 10);				
			else if (n == 2)
				setkeyvalue(f.Key2Str1, 10);
			else if (n == 3)
				setkeyvalue(f.Key3Str1, 10);
			else if (n == 4)
				setkeyvalue(f.Key4Str1, 10);
		}
		else
		{
			if (n == 1)
				setkeyvalue(f.Key1Str1, 26);				
			else if (n == 2)
				setkeyvalue(f.Key2Str1, 26);
			else if (n == 3)
				setkeyvalue(f.Key3Str1, 26);
			else if (n == 4)
				setkeyvalue(f.Key4Str1, 26);
		}
	}
	else //ASCII
	{
		if (len == 64)
		{
			if (n == 1)
				setkeyvalue(f.Key1Str1, 5);
			else if (n == 2)
				setkeyvalue(f.Key2Str1, 5);
			else if (n == 3)
				setkeyvalue(f.Key3Str1, 5);
			else if (n == 4)
				setkeyvalue(f.Key4Str1, 5);
		}
		else
		{
			if (n == 1)
				setkeyvalue(f.Key1Str1, 13);
			else if (n == 2)
				setkeyvalue(f.Key2Str1, 13);
			else if (n == 3)
				setkeyvalue(f.Key3Str1, 13);
			else if (n == 4)
				setkeyvalue(f.Key4Str1, 13);
		}
	}
}

function changeKeyLen(f)
{
	
	var v;
	var len = 0;
	
	
	if (f.wl_wep_len[0].checked==true) //64bit
		len = 64;
	else if (f.wl_wep_len[1].checked==true)
		len = 128;
	else
		return;
		
		
	v = f.Key1Type.selectedIndex;
		
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.Key1Str1, 10);
		else			
			setkeyvalue(f.Key1Str1, 26);
		
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.Key1Str1, 5);
		else
			setkeyvalue(f.Key1Str1, 13);				
	}
	
	v = f.Key2Type.value;
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.Key2Str1, 10);
		else
			setkeyvalue(f.Key2Str1, 26);
			
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.Key2Str1, 5);
		else
			setkeyvalue(f.Key2Str1, 13);				
	}
	
	
	v = f.Key3Type.value;
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.Key3Str1, 10);
		else
			setkeyvalue(f.Key3Str1, 26);
			
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.Key3Str1, 5);
		else
			setkeyvalue(f.Key3Str1, 13);				
	}
	
	v = f.Key4Type.value;
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.Key4Str1, 10);
		else
			setkeyvalue(f.Key4Str1, 26);
			
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.Key4Str1, 5);
		else
			setkeyvalue(f.Key4Str1, 13);				
	}
}
function submitF(f)
{

	var len = 0;
	
	var u = cutSpace(f.ppp_username);

	if ( u =="" )
	{
		alert(wan.aler.inputusername);
		return;
	}

	if (!rangeCheck(f.ppp_mtu,546,1492,wan.ethernet.MTUmess1)) return ;
	{
		if (!verifyIP0(f.wan_dns1,wan.ethernet.dnsipaddr)) return ;
    		
    		if (!verifyIP0(f.wan_dns2,wan.ethernet.dnsipaddr)) return ;
    		s1 = combinIP2(f.wan_dns1);
    		s2 = combinIP2(f.wan_dns2);
    		if ( (s1 != "" && s1 != "0.0.0.0") || (s2 != "" && s2 != "0.0.0.0") )
    			f.wan_dns_enable.value=1;
    		else
    			f.wan_dns_enable.value=0;
    		
    		//setCfg( "wan_dns1", s1 );
				//setCfg( "wan_dns2", s2 );
   }
  
    		
	if ( f.ppp_idletime.value == 0 )
		f.ppp_demand.value = 0;
	else
	{	
		if (!rangeCheck(f.ppp_idletime,60,3600,wan.ethernet.hanguptime)) return ;
		f.ppp_demand.value = 1;
	}
		
	if (f.AuthMode.value == 'OPEN' || f.AuthMode.value == 'SHARED' || f.AuthMode.value == 'WEPAUTO')
	{
		if (f.EncrypType.value == 'WEP')
		{
			var weplen = 0;
			if (f.wl_wep_len[0].checked)
				len = 5;
			else
				len = 13;
				
			if (f.Key1Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
				
			if(check_wep(f.Key1Str1, weplen)==false)
			{
				f.Key1Str1.focus();
				return;
			}
	
			if (f.Key2Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
				
			if(check_wep(f.Key2Str1, weplen)==false)
			{
				f.Key2Str1.focus();
				return;
			}
		
			if (f.Key3Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
				
			if(check_wep(f.Key3Str1, weplen)==false)
			{
				f.Key3Str1.focus();
				return;
			}
		
			if (f.Key4Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
			if(check_wep(f.Key4Str1, weplen)==false)
			{
				f.Key4Str1.focus();
				return;
			}
		}
	}
	else
	{
		
	}
	
	if (!verifyIP0(f.wan_dns1,wan.ethernet.dnsipaddr)) return ;
    		
	if (!verifyIP0(f.wan_dns2,wan.ethernet.dnsipaddr)) return ;
		s1 = combinIP2(f.wan_dns1);
		s2 = combinIP2(f.wan_dns2);
	if ( (s1 != "" && s1 != "0.0.0.0") || (s2 != "" && s2 != "0.0.0.0") )
		f.wan_dns_enable.value=1;
	else
		f.wan_dns_enable.value=0;
    			
	
  	f.submit_button.value = "Wifi_client_pppoe";

	f.action.value = "Apply";

  	f.submit();	
}


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=wan_proto value=8>
<input type=hidden name=action value="Apply">	
<input type=hidden name=wan_dns_enable value=1>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(wan.ethernet.wansetup)</script></B>
<TR class=textCell><TD width=150 class=textCell><script type="text/javascript">Capture(wan.ethernet.intercontype)</script><TD colspan=2>
<select name=IPMode onChange=selectIPModeWAN(this.value)><SCRIPT>WriteWiFiWanOptions(10);</SCRIPT>

</select>
<tr class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.pppoeusername)</script><TD><input name=ppp_username size=25 maxlength=64>
<TR class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.pppoepasswd)</script>
<TD><input type=password name=ppp_passwd size=27 maxlength=64 value=********>
<TR class=textCell><TD>MTU<TD><input name=ppp_mtu size=25 maxlength=4 onChange=mtuCheck(this,546,1492)>&nbsp;(546~1492)
	<input name=ppp_idletime value=0 type=hidden>
	<!--
	<TR class=textCell>
		<TD>空闲自动挂断时间
			<TD><select name=ppp_idletime size=1>
				<OPTION VALUE=60>1 分钟 
					<OPTION VALUE=120>2 分钟 
						<OPTION VALUE=300>5 分钟 
							<OPTION VALUE=600>10 分钟 
								<OPTION VALUE=1800>30 分钟 
									<OPTION VALUE=3600>60 分钟 
										<OPTION VALUE=0>0 
											</select> &nbsp;(0表示永远在线) -->
											<input name=ppp_demand type=hidden>
<SCRIPT language=JavaScript>

{
var m = '<TR class=textCell><TD>'+wan.ethernet.primarydnsserver+'<TD><input name=wan_dns1 size=25 maxlength=15>&nbsp;('+wan.ethernet.option+')';

m += '<TR class=textCell><TD>'+wan.ethernet.secondarydnsserver+'<TD><input name=wan_dns2 size=25 maxlength=15>&nbsp;('+wan.ethernet.option+')';
m += '<TR class=textCell><TD>'+share.hostname+'<TD><input name=wan_hostname size=25 maxlength=16>&nbsp;('+wan.ethernet.option+')';
m += '<TR class=textCell><TD>'+wan.ethernet.servicename+'<TD><input name=ppp_service size=25 maxlength=60>&nbsp;('+wan.ethernet.option+')';
document.writeln(m);
}
</script>
<TR><TD width=150 class=textCell><script>Capture(share.serverapssid);</script><TD><input name=remoteap_ssid size=25 maxlength=32>

<script>
	if ( basemode==3 )
	{	
		document.write("&nbsp;<input id=scan_wireless class=actbutton type=button name='scan_wireless' value='"+share.searchap+"...' onclick=pop_scanwin()>");
			
		m = "<tr class=textCell>";
		m += "<td>" + share.statuswificonnectstatus + "</td>";
	  m += "<td><div id=curAPName><font color=red>";
		if ( connectAPArr[0]=="" )
			m += share.statusdisconnected;
		else
			m += share.statusconnectionsuccessful+" \"" + connectAPArr[0]+"\" " + "[" + connectAPArr[2] + " " + (connectAPArr.length >3 ? connectAPArr[3]:"") + "]";
		m += "</font></div></td>";
		document.write(m);
	}

</SCRIPT>


<TR><TD colspan=2><hr>
<TR><TD class=titleCell colspan=2><script type="text/javascript">Capture(share.wlsecurwlsecurity)</script>
&nbsp;&nbsp;<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecursecuritymode)</script><TD width=480 class=textCell>
	<select name="AuthMode" onchange=selAuth(this.form)>
		<option value=Disable><script type="text/javascript">Capture(share.disable)</script>
		<option value=OPEN>Open System
<!--   	<option value=SHARED>Shared
		<option value=WEPAUTO>WEP Auto -->
		<option value=WPAPSK>WPA-PSK
		<option value=WPA2PSK>WPA2-PSK
		<option value=WPA1PSKWPA2PSK>WPA1PSKWPA2PSK

	  </option>
</select>
<TR id="div_Enc"><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurencrypttype)</script><TD class=textCell>
<select name=EncrypType  onchange=selWep(this.form)>
<option value=NONE>None
<option value=WEP>WEP
</select>
</td></tr>

<TR><TD colspan=3>
 <table id="div_WEP" name="div_WEP"  width=100% cellSpacing=0 cellPadding=1 border=0 style="display:none">
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwepkeylenth)</script><TD class=textCell>
<input name="wl_wep_len" type="radio" value=0 onClick="changeKeyLen( this.form )" >64 bit
<input name="wl_wep_len" type="radio" value=1 onClick="changeKeyLen( this.form )" >128 bit

<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurdefaultkeyid)</script><TD class=textCell>
<select name=DefaultKeyID>
		<option value=1><script type="text/javascript">Capture(share.wlsecurkey)</script>1</option>
		<option value=2><script type="text/javascript">Capture(share.wlsecurkey)</script>2</option>
		<option value=3><script type="text/javascript">Capture(share.wlsecurkey)</script>3</option>
		<option value=4><script type="text/javascript">Capture(share.wlsecurkey)</script>4</option>
	</select>
	
<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>1<TD class=textCell >
<select name=Key1Type onchange=selKeyType(this)>
		<option value=0><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="Key1Str1" type="text" class="text" size=26>

<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>2<TD class=textCell >
<select name=Key2Type onchange=selKeyType(this)>
		<option value=0 ><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1 ><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="Key2Str1" type="text" class="text" size=26>

<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>3<TD class=textCell >
<select name=Key3Type onchange=selKeyType(this)>
		<option value=0><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="Key3Str1" type="text" class="text" size=26>


<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>4<TD class=textCell >
<select name=Key4Type onchange=selKeyType(this)>
		<option value=0 ><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1 ><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="Key4Str1" type="text" class="text" size=26>
</table>
</td></tr>

<TR><TD colspan=3>
<table id="div_WPA" name="div_WPA"  width=100% cellSpacing=0 cellPadding=1 border=0 style="display:none">

<TR><TD class=titleCell colspan=2><b><script type="text/javascript">Capture(share.wlsecurwpapsk)</script></b>
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurencrypttype)</script><TD class=textCell>
<input name="WPAEncrypType" type="radio"  value="TKIP">TKIP
<input name="WPAEncrypType" type="radio" value="AES" >AES
<input name="WPAEncrypType" type="radio" value="TKIPAES">TKIPAES

<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwpapskkey)</script><TD class=textCell>
<input name="WPAPSK1" type="text" class="text" size="25" maxlength="64">

</table>



</TABLE></td>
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
