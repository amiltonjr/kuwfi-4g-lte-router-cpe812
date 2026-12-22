<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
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
addCfg("RekeyInterval","RekeyInterval","<% nvram_get("RekeyInterval"); %>" );

addCfg("PMKCachePeriod","PMKCachePeriod","<% nvram_get("PMKCachePeriod"); %>" );
addCfg("PreAuth","PreAuth","<% nvram_get("PreAuth"); %>" );

addCfg("wl_wep_len", "wl_wep_len", "<% nvram_get("wl_wep_len"); %>");

addCfg("RADIUS_Server","RADIUS_Server","<% nvram_get("RADIUS_Server"); %>" );
addCfg("RADIUS_Port","RADIUS_Port","<% nvram_get("RADIUS_Port"); %>" );
addCfg("RADIUS_Key","RADIUS_Key","<% nvram_get("RADIUS_Key"); %>" );
addCfg("session_timeout_interval","session_timeout_interval","<% nvram_get("session_timeout_interval"); %>" );
addCfg("idle_timeout_interval","idle_timeout_interval","<% nvram_get("idle_timeout_interval"); %>" );

<% runtime_var(); %>

function selAuth(f)
{
	
	if ( (f.AuthMode.value == 'Disable' ) )
	{
	        document.getElementById("encryt").value = 'NONE';
		HiddenDocumentId("div_Enc");
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_WPA");
		HiddenDocumentId("div_RADIUS");
		HiddenDocumentId("div_WPA2");
	}
	//else if (f.AuthMode.value == 'OPEN' || f.AuthMode.value == 'WEPAUTO' )
	else if ( f.AuthMode.value == 'WEPAUTO' )
	{
		f.EncrypType.value="WEP";
		HiddenDocumentId("div_WPA");
		HiddenDocumentId("div_Enc");
		HiddenDocumentId("div_RADIUS");
		HiddenDocumentId("div_WPA2");
		ShowDocumentId("div_WEP");
		
	}
	else if ( f.AuthMode.value == 'SHARED' || f.AuthMode.value == 'OPEN' )
	{
		HiddenDocumentId("div_WPA");
		HiddenDocumentId("div_RADIUS");
		HiddenDocumentId("div_WPA2");
		
		ShowDocumentId("div_Enc");
		if (f.EncrypType.value == 'WEP')
		{
			ShowDocumentId("div_WEP");
		}				
	}
	else if (f.AuthMode.value == 'WPA' || f.AuthMode.value == 'WPA2' || f.AuthMode.value == 'WPA1WPA2' )
	{
	        document.getElementById("encryt").value = 'NONE';
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_Enc");
		ShowDocumentId("div_WPA");
		ShowDocumentId("div_RADIUS");
		
		if ( f.AuthMode.value == 'WPA2' )
		{
			ShowDocumentId("div_WPA2");
		}
		if ( f.AuthMode.value == 'WPA' )
		{
			f.WPAEncrypType[2].disabled=true;
		}
		else
			f.WPAEncrypType[2].disabled=false;
	}
	else if (f.AuthMode.value == 'WPAPSK' || f.AuthMode.value == 'WPA2PSK' || f.AuthMode.value == 'WPAPSKWPA2PSK' )
	{
	        document.getElementById("encryt").value = 'NONE';
		HiddenDocumentId("div_WEP");
		HiddenDocumentId("div_Enc");
		HiddenDocumentId("div_RADIUS");
		HiddenDocumentId("div_WPA2");
		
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
	if (f.EncrypType.value == 'NONE')
	{
		HiddenDocumentId("div_WEP");
	}
	else  if (f.EncrypType.value == 'WEP')
	{
		ShowDocumentId( "div_WEP" );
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

//add by cui 2009.07.02
function check_wpapsk_keylen( idx )
{
    var i;
	var len;
	len=idx.value.length;
	if(idx.value.length==64)
	{
	     for(i=0; i<len; i++) 
		{
			 if((idx.value.charAt(i) >= '0' && idx.value.charAt(i) <= '9') ||
				 (idx.value.charAt(i) >= 'a' && idx.value.charAt(i) <= 'f') ||
				 (idx.value.charAt(i) >= 'A' && idx.value.charAt(i) <= 'F'))
				 continue;
		      else
			  {
			  	 alert(share.wlsecuralerwpapskkeylenerr);
		      	 return false;
			  }
		}
	}
	else
	{
	     if(len < 8 || len> 63)
	    {
	          alert(share.wlsecuralerwpapskkeylenerr);
			  return false;	
	     }
	}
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
	   document.getElementById("encryt").value = 'NONE';
           document.getElementById("div_WEP").style.display = 'none';
	   if(f.AuthMode.value != 'Disable')
	   {
	      if(check_wpapsk_keylen(f.WPAPSK1)==false)
		  {
		      f.WPAPSK1.focus();
		      return;		
		  }       
	    }
	}
	
	f.submit_button.value = "wlan_security";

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
</HEAD>
<body onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>

<input type=hidden name=action value="Apply">		
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=2><b><script type="text/javascript">Capture(share.wlsecurwlsecurity)</script></b>
&nbsp;&nbsp;<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecursecuritymode)</script><TD width=480 class=textCell>
	<select name="AuthMode" onchange=selAuth(this.form)>
		<option value=Disable><script type="text/javascript">Capture(share.disable)</script>
		<option value=OPEN>Open System
		<!-- <option value=SHARED>Shared
		<option value=WEPAUTO>WEP Auto 
		<option value=WPA>WPA -->
		<option value=WPAPSK>WPA-PSK
		<!-- <option value=WPA2>WPA2 -->
		<option value=WPA2PSK>WPA2-PSK
		<option value=WPAPSKWPA2PSK>WPA-PSK/WPA2-PSK
		<!-- <option value=WPA1WPA2>WPA1WPA2 -->
	  </option>
</select>
<TR id="div_Enc"><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurencrypttype)</script><TD class=textCell>
<select id=encryt name=EncrypType  onchange=selWep(this.form)>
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
	
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwepkey)</script>1<TD class=textCell >
<select name=Key1Type onchange=selKeyType(this)>
		<option value=0><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="Key1Str1" type="text" class="text" size=26>

<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwepkey)</script>2<TD class=textCell >
<select name=Key2Type onchange=selKeyType(this)>
		<option value=0 ><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1 ><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="Key2Str1" type="text" class="text" size=26>

<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwepkey)</script>3<TD class=textCell >
<select name=Key3Type onchange=selKeyType(this)>
		<option value=0><script type="text/javascript">Capture(share.wlsecurhex)</script></option>
		<option value=1><script type="text/javascript">Capture(share.wlsecurchar)</script></option>
	</select>
<input name="Key3Str1" type="text" class="text" size=26>


<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurwepkey)</script>4<TD class=textCell >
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
<input name="WPAPSK1" type="text" class="text" size="64" maxlength="64"><TR><TD width=150 class=textCell><TD class=textCell>(<script type="text/javascript">Capture(share.wlsecurpsklenmess)</script>)

<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurrekeyinterval)</script><TD class=textCell>
<input name="RekeyInterval" type="text" size="4" maxlength="4">&nbsp;<script type="text/javascript">Capture(share.seconds)</script>
</table>
</TR></TD>

<TR><TD colspan=3>
 <table id="div_WPA2" name="div_RADIUS"  width=100% cellSpacing=0 cellPadding=1 border=0 style="display:none">
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurkeypairsbufcycle)</script><TD class=textCell>
<input name="PMKCachePeriod" type="text" size="4" maxlength="4">&nbsp;<script type="text/javascript">Capture(share.minute)</script> 
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurpreauth)</script><TD class=textCell>
<input name="PreAuth" type="radio" value="0" ><script type="text/javascript">Capture(share.disable)</script> &nbsp;
<input name="PreAuth" type="radio" value="1" ><script type="text/javascript">Capture(share.enable)</script> &nbsp;
</td></tr>
</table>

<TR><TD colspan=3>
 <table id="div_RADIUS" name="div_RADIUS"  width=100% cellSpacing=0 cellPadding=1 border=0 style="display:none">
<TR><TD class=titleCell colspan=2><b><script type="text/javascript">Capture(share.wlsecurraduisd)</script></b>
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.ipaddr)</script><TD class=textCell>
<input name="RADIUS_Server" maxLength=15 size=17>
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.port)</script><TD class=textCell>
<input name="RADIUS_Port" maxLength=5 size=5>
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurraduiskey)</script><TD class=textCell>
<input name="RADIUS_Key" maxLength=64 size=17>
<TR><TD width=150 class=textCell><script type="text/javascript">
Capture(share.wlsecursessiontimeout)</script><TD class=textCell>
<input name="session_timeout_interval" maxLength=4 size=5>
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlsecurfreetimeout)</script><TD class=textCell>
<input name="idle_timeout_interval" maxLength=4 size=5>
</table>
</td></tr>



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
