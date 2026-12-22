<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
	
addCfg("WANT","WanConnection","11");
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


addCfg("ApCliAuthMode","ApCliAuthMode","<% nvram_get("ApCliAuthMode"); %>" );
addCfg("ApCliEncrypType","ApCliEncrypType","<% nvram_get("ApCliEncrypType"); %>" );
addCfg("ApCliDefaultKeyID","ApCliDefaultKeyID","<% nvram_get("ApCliDefaultKeyID"); %>" );
addCfg("ApCliKey1Type","ApCliKey1Type","<% nvram_get("ApCliKey1Type"); %>" );
addCfg("ApCliKey2Type","ApCliKey2Type","<% nvram_get("ApCliKey2Type"); %>" );
addCfg("ApCliKey3Type","ApCliKey3Type","<% nvram_get("ApCliKey3Type"); %>" );
addCfg("ApCliKey4Type","ApCliKey4Type","<% nvram_get("ApCliKey4Type"); %>" );

addCfg("ApCliKey1Str","ApCliKey1Str","<% nvram_get("ApCliKey1Str"); %>" );
addCfg("ApCliKey2Str","ApCliKey2Str","<% nvram_get("ApCliKey2Str"); %>" );
addCfg("ApCliKey3Str","ApCliKey3Str","<% nvram_get("ApCliKey3Str"); %>" );
addCfg("ApCliKey4Str","ApCliKey4Str","<% nvram_get("ApCliKey4Str"); %>" );

addCfg("ApCliWPAPSK","ApCliWPAPSK","<% nvram_get("ApCliWPAPSK"); %>" );
addCfg("ApCliWPAEncrypType","ApCliWPAEncrypType","<% nvram_get("ApCliWPAEncrypType"); %>" );

addCfg("ApCliSsid","ApCliSsid","<% nvram_get("ApCliSsid"); %>" );
addCfg("ApCliBssid","ApCliBssid","<% nvram_get("ApCliBssid"); %>" );
addCfg("ApCli_wl_wep_len", "ApCli_wl_wep_len", "<% nvram_get("ApCli_wl_wep_len"); %>");

var connectAP= "<% cur_connected_ap(); %>";
var connectAPArr = connectAP.split(';');

<% runtime_var(); %>

function pop_scanwin()
{
	
	if(window.WirelessWin && !window.WirelessWin.closed)
	{
		 window.WirelessWin.close();
	}
		
	WirelessWin = window.open('scan_wireless.asp',"",
            'width=650,height=400,toolbar=no,status=no,scrollbars=yes,resizable=no,menubar=no');

}

function selAuth(f)
{
	
	if ( (f.ApCliAuthMode.value == 'Disable' ) )
	{
		HiddenDocumentId("div_Enc");
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_WPA");
	}
	else if ( f.ApCliAuthMode.value == 'WEPAUTO' )
	{
		f.ApCliEncrypType.value="WEP";
		HiddenDocumentId("div_WPA");
		HiddenDocumentId("div_Enc");
		ShowDocumentId("div_WEP");
		
	}
	else if ( f.ApCliAuthMode.value == 'SHARED' || f.ApCliAuthMode.value == 'OPEN' )
	{
		HiddenDocumentId("div_WPA");
		ShowDocumentId("div_Enc");
		if (f.ApCliEncrypType.value == 'WEP')
		{
			ShowDocumentId("div_WEP");
		}				
	}
	else if (f.ApCliAuthMode.value == 'WPA' || f.ApCliAuthMode.value == 'WPA2' || f.ApCliAuthMode.value == 'WPA1WPA2' )
	{
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_Enc");
		
		ShowDocumentId("div_WPA");
		
		if ( f.ApCliAuthMode.value == 'WPA' )
		{
			f.ApCliWPAEncrypType[2].disabled=true;
		}
		else
			f.ApCliWPAEncrypType[2].disabled=false;
	}
	else if (f.ApCliAuthMode.value == 'WPAPSK' || f.ApCliAuthMode.value == 'WPA2PSK' || f.ApCliAuthMode.value == 'WPA1PSKWPA2PSK' )
	{
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_Enc");
	
		ShowDocumentId("div_WPA");
		
		if ( f.ApCliAuthMode.value == 'WPAPSK' )
		{
			f.ApCliWPAEncrypType[2].disabled=true;
		}
		else
			f.ApCliWPAEncrypType[2].disabled=false;
	}
}

function selWep(f)
{

	if (f.ApCliAuthMode.value == 'Disable' ) return;
	if (f.ApCliAuthMode.value == 'WPAPSK' || f.ApCliAuthMode.value == 'WPA2PSK' || f.ApCliAuthMode.value == 'WPA1PSKWPA2PSK' ) return;
	if (f.ApCliAuthMode.value == 'WPA' || f.ApCliAuthMode.value == 'WPA2' || f.ApCliAuthMode.value == 'WPA1WPA2' ) return;
	
	if (f.ApCliEncrypType.value == 'NONE')
	{
		HiddenDocumentId("div_WEP");
	}
	else  if (f.ApCliEncrypType.value == 'WEP')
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
	
	if (f.ApCli_wl_wep_len[0].checked==true) //64bit
		len = 64;
	else if (f.ApCli_wl_wep_len[1].checked==true)
		len = 128;
	else
		return;
	
	if (I.name == 'ApCliKey1Type')
		n = 1;
	else if (I.name == 'ApCliKey2Type')
		n = 2;
	else if (I.name == 'ApCliKey3Type')
		n = 3;
	else if (I.name == 'ApCliKey4Type')
		n = 4;
	else
		return;	
			
	if (v == 0) //HEX
	{
		if (len == 64)
		{
			if (n == 1)
				setkeyvalue(f.ApCliKey1Str, 10);				
			else if (n == 2)
				setkeyvalue(f.ApCliKey2Str, 10);
			else if (n == 3)
				setkeyvalue(f.ApCliKey3Str, 10);
			else if (n == 4)
				setkeyvalue(f.ApCliKey4Str, 10);
		}
		else
		{
			if (n == 1)
				setkeyvalue(f.ApCliKey1Str, 26);				
			else if (n == 2)
				setkeyvalue(f.ApCliKey2Str, 26);
			else if (n == 3)
				setkeyvalue(f.ApCliKey3Str, 26);
			else if (n == 4)
				setkeyvalue(f.ApCliKey4Str, 26);
		}
	}
	else //ASCII
	{
		if (len == 64)
		{
			if (n == 1)
				setkeyvalue(f.ApCliKey1Str, 5);
			else if (n == 2)
				setkeyvalue(f.ApCliKey2Str, 5);
			else if (n == 3)
				setkeyvalue(f.ApCliKey3Str, 5);
			else if (n == 4)
				setkeyvalue(f.ApCliKey4Str, 5);
		}
		else
		{
			if (n == 1)
				setkeyvalue(f.ApCliKey1Str, 13);
			else if (n == 2)
				setkeyvalue(f.ApCliKey2Str, 13);
			else if (n == 3)
				setkeyvalue(f.ApCliKey3Str, 13);
			else if (n == 4)
				setkeyvalue(f.ApCliKey4Str, 13);
		}
	}
}

function changeKeyLen(f)
{
	
	var v;
	var len = 0;
	
	
	if (f.ApCli_wl_wep_len[0].checked==true) //64bit
		len = 64;
	else if (f.ApCli_wl_wep_len[1].checked==true)
		len = 128;
	else
		return;
		
		
	v = f.ApCliKey1Type.selectedIndex;
		
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey1Str, 10);
		else			
			setkeyvalue(f.ApCliKey1Str, 26);
		
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey1Str, 5);
		else
			setkeyvalue(f.ApCliKey1Str, 13);				
	}
	
	v = f.ApCliKey2Type.value;
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey2Str, 10);
		else
			setkeyvalue(f.ApCliKey2Str, 26);
			
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey2Str, 5);
		else
			setkeyvalue(f.ApCliKey2Str, 13);				
	}
	
	
	v = f.ApCliKey3Type.value;
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey3Str, 10);
		else
			setkeyvalue(f.ApCliKey3Str, 26);
			
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey3Str, 5);
		else
			setkeyvalue(f.ApCliKey3Str, 13);				
	}
	
	v = f.ApCliKey4Type.value;
	if (v == 0) //HEX
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey4Str, 10);
		else
			setkeyvalue(f.ApCliKey4Str, 26);
			
	}
	else //ASCII
	{
		if (len == 64)
			setkeyvalue(f.ApCliKey4Str, 5);
		else
			setkeyvalue(f.ApCliKey4Str, 13);				
	}
}

function submitF(f) 
{
	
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
		

	var len = 0;
	if (f.ApCliAuthMode.value == 'OPEN' || f.ApCliAuthMode.value == 'SHARED' || f.ApCliAuthMode.value == 'WEPAUTO')
	{
		if (f.ApCliEncrypType.value == 'WEP')
		{
			var weplen = 0;
			if (f.ApCli_wl_wep_len[0].checked)
				len = 5;
			else
				len = 13;
				
			if (f.ApCliKey1Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
				
			if(check_wep(f.ApCliKey1Str, weplen)==false)
			{
				f.ApCliKey1Str.focus();
				return;
			}
	
			if (f.ApCliKey2Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
				
			if(check_wep(f.ApCliKey2Str, weplen)==false)
			{
				f.ApCliKey2Str.focus();
				return;
			}
		
			if (f.ApCliKey3Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
				
			if(check_wep(f.ApCliKey3Str, weplen)==false)
			{
				f.ApCliKey3Str.focus();
				return;
			}
		
			if (f.ApCliKey4Type[0].selected) //HEX
				weplen = len * 2;
			else
				weplen = len;
			if(check_wep(f.ApCliKey4Str, weplen)==false)
			{
				f.ApCliKey4Str.focus();
				return;
			}
		}
	}
	else
	{
		
	}
	
	f.submit_button.value = "ap_client_pppoe";

	f.action.value = "Apply";

  f.submit();	
}


function init(f)
{
	cfg2Form(f);
	selAuth(f);
	selWep(f);
	changeKeyLen(f);
}
</SCRIPT>
</head>
<body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<input type=hidden name=wan_proto value=11>
<input type=hidden name=wan_dns_enable value=1>
<input type=hidden name=ApCliEnable value=1>
<input type=hidden name=ApCliBssid>
<input type=hidden name=ApCliChannel>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(wan.ethernet.wansetup)</script></B>

<TR class=textCell><TD width=150><script type="text/javascript">Capture(wan.ethernet.intercontype)</script><TD colspan=2>
<select name=IPMode onChange=selectIPModeWAN(this.value)><SCRIPT>WriteApWanOptions(11);</SCRIPT>
</select><tr class=textCell><TD><script type="text/javascript">Capture(wan.ethernet.pppoeusername)</script><TD><input name=ppp_username size=25 maxlength=64>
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
<TR><TD width=150 class=textCell><script>Capture(share.serverapssid);</script><TD><input name=ApCliSsid size=25 maxlength=32>

<script>
	if ( basemode==4 )
	{	
		document.write("&nbsp;<input id=scan_wireless class=actbutton type=button name='scan_wireless' value='"+share.searchap+"...' onclick=pop_scanwin()>");
			
		m = "<tr class=textCell>";
		m += "<td>" + share.statuswificonnectstatus + "</td>";
	  m += "<td><div id=curAPName><font color=red>";
		if ( connectAPArr[0]=="" )
			m += share.statusdisconnected;
		else
			m += share.statusconnectionsuccessful+" \"" + connectAPArr[0]+"\" " + "[" + connectAPArr[2] + "]";
		m += "</font></div></td>";
		document.write(m);
	}

</SCRIPT>
<TR><TD colspan=2><hr>
<TR><TD class=titleCell colspan=2><script type="text/javascript">Capture(share.wlsecurwlsecurity)</script>
&nbsp;&nbsp;<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecursecuritymode)</script><TD width=480 class=textCell>
	<select name="ApCliAuthMode" onchange=selAuth(this.form)>
		<option value=Disable><script type="text/javascript">Capture(share.disable)</script>
		<option value=OPEN>Open System
<!--		<option value=SHARED>Shared
		<option value=WEPAUTO>WEP Auto -->
		<option value=WPAPSK>WPA-PSK
		<option value=WPA2PSK>WPA2-PSK
		<option value=WPA1PSKWPA2PSK>WPA1PSKWPA2PSK
	  </option>
</select>
<TR id="div_Enc"><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurencrypttype)</script><TD class=textCell>
<select name=ApCliEncrypType  onchange=selWep(this.form)>
<option value=NONE>None
<option value=WEP>WEP
</select>
</td></tr>

<TR><TD colspan=3>
 <table id="div_WEP" name="div_WEP"  width=100% cellSpacing=0 cellPadding=1 border=0 style="display:none">
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwepkeylenth)</script><TD class=textCell>
<input name="ApCli_wl_wep_len" type="radio" value=0 onClick="changeKeyLen( this.form )" >64 bit
<input name="ApCli_wl_wep_len" type="radio" value=1 onClick="changeKeyLen( this.form )" >128 bit

<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurdefaultkeyid)</script><TD class=textCell>
<select name=ApCliDefaultKeyID>
		<option value=1><script type="text/javascript">Capture(share.wlsecurkey)</script>1</option>
		<option value=2><script type="text/javascript">Capture(share.wlsecurkey)</script>2</option>
		<option value=3><script type="text/javascript">Capture(share.wlsecurkey)</script>3</option>
		<option value=4><script type="text/javascript">Capture(share.wlsecurkey)</script>4</option>
	</select>
	
<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>1<TD class=textCell >
<select name=ApCliKey1Type onchange=selKeyType(this)>
		<option value=0><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="ApCliKey1Str" type="text" class="text" size=26>

<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>2<TD class=textCell >
<select name=ApCliKey2Type onchange=selKeyType(this)>
		<option value=0 ><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1 ><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="ApCliKey2Str" type="text" class="text" size=26>

<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>3<TD class=textCell >
<select name=ApCliKey3Type onchange=selKeyType(this)>
		<option value=0><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="ApCliKey3Str" type="text" class="text" size=26>


<TR><TD width=150 class=textCell>WEP <script type="text/javascript">Capture(share.wlsecurkey)</script>4<TD class=textCell >
<select name=ApCliKey4Type onchange=selKeyType(this)>
		<option value=0 ><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1 ><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="ApCliKey4Str" type="text" class="text" size=26>
</table>
</td></tr>

<TR><TD colspan=3>
<table id="div_WPA" name="div_WPA"  width=100% cellSpacing=0 cellPadding=1 border=0 style="display:none">

<TR><TD class=titleCell colspan=2><b><script type="text/javascript">Capture(share.wlsecurwpapsk)</script></b>
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurencrypttype)</script><TD class=textCell>
<input name="ApCliWPAEncrypType" type="radio"  value="TKIP">TKIP
<input name="ApCliWPAEncrypType" type="radio" value="AES" >AES
<input name="ApCliWPAEncrypType" type="radio" value="TKIPAES">TKIPAES

<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwpapskkey)</script><TD class=textCell>
<input name="ApCliWPAPSK" type="text" class="text" size="25" maxlength="64">

</table>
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
