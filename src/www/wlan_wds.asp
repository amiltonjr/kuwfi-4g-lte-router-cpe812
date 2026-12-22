<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("WdsEnable","WdsEnable","<% nvram_get("WdsEnable"); %>" );
addCfg("WdsEncrypType","WdsEncrypType","<% nvram_get("WdsEncrypType"); %>" );
addCfg("WdsKey","WdsKey","<% nvram_get("WdsKey"); %>" );
addCfg("WdsList","WdsList","<% nvram_get("WdsList"); %>" );

var wds_List = "<% nvram_get("WdsList"); %>";

var List_Array = wds_List.split(';');

<% runtime_var(); %>

function submitF(f)
{

	var all_wds_list = '';
	if (f.WdsEnable.options.selectedIndex >= 2)
	{
		var re = /[A-Fa-f0-9]{2}:[A-Fa-f0-9]{2}:[A-Fa-f0-9]{2}:[A-Fa-f0-9]{2}:[A-Fa-f0-9]{2}:[A-Fa-f0-9]{2}/;
		for (i = 1; i <= 4; i++)
		{
			if (eval("f.wds_"+i).value == "")
				continue;
			if (!re.test(eval("f.wds_"+i).value)) {
				alert(share.wlwdsalerinputrightwlmac+" (XX:XX:XX:XX:XX:XX)");
				return false;
			}
			else {
				all_wds_list += eval("f.wds_"+i).value;
				all_wds_list += ';';
			}
		}
		if (all_wds_list == "")
		{
			alert(share.wlwdsalerwdsmacnotnull);
			f.wds_1.focus();
			f.wds_1.select(); 
			return false;
		}
		else
		{
			f.WdsList.value = all_wds_list;
			
		}
	}
	
	f.submit_button.value = "wlan_wds";

	f.action.value = "Apply";

  	f.submit();
}




function init(f)
{
	var num;
	cfg2Form(f);
	
	
	WdsModeOnChange(f);
	WdsSecurityOnChange(f);
	
	num = List_Array.length;
	if ( num > 4 ) num = 4;
	for (i=1;i<=num;i++) 
	{		
		eval("f.wds_"+i).value = List_Array[i-1];
	}
}


function WdsModeOnChange(f)
{
	
	HiddenDocumentId("div_wds_phy_mode");
	f.WdsPhyMode.disabled = true;

	HiddenDocumentId("div_wds_encryp_type");
	f.WdsEncrypType.disabled = true;

	HiddenDocumentId("div_wds_encryp_key");
	f.WdsKey.disabled = true;

	HiddenDocumentId("wds_mac_list_1");
	f.wds_1.disabled = true;

	HiddenDocumentId("wds_mac_list_2");
	f.wds_2.disabled = true;

	HiddenDocumentId("wds_mac_list_3");
	f.wds_3.disabled = true;
	
	HiddenDocumentId("wds_mac_list_4");
	f.wds_4.disabled = true;

	if (f.WdsEnable.options.selectedIndex >= 1)
	{
		
		ShowDocumentId("div_wds_phy_mode");
		f.WdsPhyMode.disabled = false;
		ShowDocumentId("div_wds_encryp_type");
		ShowDocumentId("div_wds_encryp_type");
		f.WdsEncrypType.disabled = false;

		if (f.wds_encryp_type.options.selectedIndex >= 1)
		{
			ShowDocumentId("div_wds_encryp_key");
			f.WdsKey.disabled = false;
		}
	}

	if (f.WdsEnable.options.selectedIndex >= 2)
	{
		ShowDocumentId("wds_mac_list_1");
		f.wds_1.disabled = false;
		ShowDocumentId("wds_mac_list_2");
		f.wds_2.disabled = false;
		ShowDocumentId("wds_mac_list_3");
		f.wds_3.disabled = false;
		ShowDocumentId("wds_mac_list_4");
		f.wds_4.disabled = false;
	}
}

function WdsSecurityOnChange(f)
{
	HiddenDocumentId("div_wds_encryp_key");
	f.WdsKey.disabled = true;
	
	if (f.WdsEncrypType.options.selectedIndex >= 1)
	{
		ShowDocumentId("div_wds_encryp_key");
		f.WdsEncrypType.disabled = false;
		f.WdsKey.disabled = false;
	}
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
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=2><b><script type="text/javascript">Capture(share.wlwdswlwds)</script>(WDS)</b>
&nbsp;&nbsp;
<tr> 
    <td width=150><script type="text/javascript">Capture(share.wlwdswdsmode)</script></td>
    <td>
      <select name="WdsEnable" size="1" onChange="WdsModeOnChange(this.form)">
	<option value=0><script type="text/javascript">Capture(share.disable)</script></option>
	<option value=4><script type="text/javascript">Capture(share.wlwdslazymode)</script></option>
	<option value=2><script type="text/javascript">Capture(share.wlwdsbridgemode)</script></option>
	<option value=3><script type="text/javascript">Capture(share.wlwdsrepeatermode)</script></option>
      </select>
    </td>
  </tr>
  <tr id="div_wds_phy_mode" name="div_wds_phy_mode"> 
    <td ><script type="text/javascript">Capture(share.wlwdsphymode)</script></td>
    <td>
      <select name="WdsPhyMode" id="wds_phy_mode" size="1">
	<option value="CCK">CCK</option>
	<option value="OFDM">OFDM</option>
	<option value="HTMIX">HTMIX</option>
	<option value="GREENFIELD">GREENFIELD</option>
      </select>
    </td>
  </tr>
  <tr id="div_wds_encryp_type" name="div_wds_encryp_type"> 
    <td><script type="text/javascript">Capture(share.wlwdsencrypttype)</script></td>
    <td>
      <select name="WdsEncrypType" id="wds_encryp_type" size="1" onChange="WdsSecurityOnChange(this.form)">
	<option value="NONE">NONE</option>
	<option value="WEP">WEP</option>
	<option value="TKIP">TKIP</option>
	<option value="AES">AES</option>
      </select>
    </td>
  </tr>
  <tr id="div_wds_encryp_key" name="div_wds_encryp_key">
    <td><script type="text/javascript">Capture(share.wlwdswdsencryptkey)</script></td>
    <td><input type=text name=WdsKey size=28 maxlength=64 value=""></td>
  </tr>
  <tr id="wds_mac_list_1" name="wds_mac_list_1">
    <td><script type="text/javascript">Capture(share.wlwdswdsmac)</script></td>
    <td><input type=text name=wds_1 size=20 maxlength=17 value=""></td>
  </tr>
  <tr id="wds_mac_list_2" name="wds_mac_list_2">
    <td><script type="text/javascript">Capture(share.wlwdswdsmac)</script></td>
    <td><input type=text name=wds_2 size=20 maxlength=17 value=""></td>
  </tr>
  <tr id="wds_mac_list_3" name="wds_mac_list_3">
    <td><script type="text/javascript">Capture(share.wlwdswdsmac)</script></td>
    <td><input type=text name=wds_3 size=20 maxlength=17 value=""></td>
  </tr>
  <tr id="wds_mac_list_4" name="wds_mac_list_4">
    <td><script type="text/javascript">Capture(share.wlwdswdsmac)</script></td>
    <td><input type=text name=wds_4 size=20 maxlength=17 value=""></td>
  </tr>
  <input type="hidden" name="WdsList">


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
