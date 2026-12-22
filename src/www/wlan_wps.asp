<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT language=JavaScript src=js/updatevar.js></SCRIPT>
<style type="text/css">
#wps_progress_bar {
width:300px;
height:15;
margin: 0 auto;
border: 1px solid gray;
}
</style>
<SCRIPT>
addCfg("WscModeOption","WscModeOption","<% nvram_get("WscModeOption"); %>" );
addCfg("PINPBCRadio", "WscMode","<% nvram_get("WscMode"); %>");
addCfg("PIN", "WscVendorPinCode", "<% nvram_get("WscVendorPinCode"); %>");

<% runtime_var(); %>

wscM="<% nvram_get("WscMode"); %>";
wpsenable = "<% nvram_get("WscModeOption"); %>";
var wps_result;
var wps_status;
var isMenuLock = 0;


function submitF(f)
{
	f.submit_button.value = "wlan_wps";

	f.action.value = "Apply";

  	f.submit();
}

function SubmitGenPin( f)
{
	f.submit_button.value = "wlan_wps";
	f.action.value = "GenPIN";
	f.submit();
}

function ResetOOB(f)
{
	f.submit_button.value = "wlan_wps";
	f.action.value = "ResetOOB";
	f.submit();
}

function ValidateChecksum(PIN)
{
    var accum = 0;

    accum += 3 * (parseInt(PIN / 10000000) % 10);
    accum += 1 * (parseInt(PIN / 1000000) % 10);
    accum += 3 * (parseInt(PIN / 100000) % 10);
    accum += 1 * (parseInt(PIN / 10000) % 10);
    accum += 3 * (parseInt(PIN / 1000) % 10);
    accum += 1 * (parseInt(PIN / 100) % 10);
    accum += 3 * (parseInt(PIN / 10) % 10);
    accum += 1 * (parseInt(PIN / 1) % 10);

    return ((accum % 10) == 0);
}

function PINPBCFormCheck(f)
{
	var t;
	if (f.PINPBCRadio[0].checked) {
		// PIN
		if(f.PIN.value != "") {
			// Driver 1.9 supports 4 digit PIN code.
			if (f.PIN.value.length != 4 && !ValidateChecksum(f.PIN.value)) {
				alert("PIN number validation failed\n");
				return false;
			}
		}
		else
		{
				alert("Please input PIN number at first!\n");
				return false;
		}
		t = 1;
	} else {
		// PBC
		t = 2;
	}
	
	f.submit_button.value = "wlan_wps";
	f.action.value = "PinPBC";
	f.WscMode.value = t;
	f.submit();

	return true;
}



function updateclientstatusHTML(str)
{
	var all_str = new Array();
	all_str = str.split("\n");

	wpsconfigured = document.getElementById("WPSConfigured");
	if(all_str[0] == "1" || all_str[0] == "0")
		wpsconfigured.innerHTML = "No";
	else if(all_str[0] == "2")
		wpsconfigured.innerHTML = "Yes";
	else
		wpsconfigured.innerHTML = "Unknown";
	
	wpsssid = document.getElementById("WPSSSID");
	wpsssid.innerHTML = all_str[1];

	wpsauthmode = document.getElementById("WPSAuthMode");
	wpsauthmode.innerHTML = all_str[2];

	wpsencryptype = document.getElementById("WPSEncryptype");
	wpsencryptype.innerHTML = all_str[3];

	wpsdefaultkeyindex = document.getElementById("WPSDefaultKeyIndex");
	wpsdefaultkeyindex.innerHTML = all_str[4];

	wpskeytype = document.getElementById("WPSKeyType");
	if(all_str[3] == "WEP"){
		wpskeytype.innerHTML = "WPS Key(Hex value)";
	}else
		wpskeytype.innerHTML = "WPS Key(ASCII)";

	wpswpakey = document.getElementById("WPSWPAKey");
	wpswpakey.innerHTML = all_str[5];

	wpsstatus = document.getElementById("WPSCurrentStatus");
	wpsstatus.innerHTML = all_str[6];

	if(all_str[7] == "-1")
		document.getElementById("WPSInfo").value = "WSC failed";
	else if(all_str[7] == "0"){
		document.getElementById("WPSInfo").value = "WSC:" + all_str[6];
	}else if(all_str[7] == "1")
		document.getElementById("WPSInfo").value = "WSC Success";
	wps_result = all_str[7];
	wps_status = all_str[8];
}

function updateclientstatus(){
	clear_progress_bar();
	makeRequest("updateWPS.cgi", "ra0");
	if ( isMenuLock == 1) {
/*		document.WPSConfig.submitWPSEnable.disabled = true;
		document.WPSConfig.WPSEnable.disabled = true;
		document.SubmitGenPIN.GenPIN.disabled = true;
		document.SubmitOOB.submitResetOOB.disabled = true;
		document.WPS.PINPBCRadio[0].disabled = true;
		document.WPS.PINPBCRadio[1].disabled = true;
		document.WPS.PIN.disabled = true;
		document.WPS.submitWPS.disabled = true;
		document.wps_cancel.wpsCancel.disabled = false; */
		if (wps_result == "1" || wps_result == "-1") {
			isMenuLock = 0;
			window.location.reload();
		}
	} else {
/*		document.WPSConfig.submitWPSEnable.disabled = false;
		document.WPSConfig.WPSEnable.disabled = false;
		document.SubmitGenPIN.GenPIN.disabled = false;
		document.SubmitOOB.submitResetOOB.disabled = false;
		document.WPS.PINPBCRadio[0].disabled = false;
		document.WPS.PINPBCRadio[1].disabled = false;
		document.WPS.PIN.disabled = false;
		document.WPS.submitWPS.disabled = false;
		document.wps_cancel.wpsCancel.disabled = true; */
	}
	if (wps_result == "1")
		refresh_progress_bar(34);
	else
		refresh_progress_bar(wps_status);
}


function refresh_progress_bar(index)
{
	var bar_color = "blue";
	var clear = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
	var wps_progress;

	switch (1*index) {
		case 3:		// Start WSC Process
			wps_progress = 0;
			break;
		case 4:		// Received EAPOL-Start
			wps_progress = 1;
			break;
		case 5:		// Sending EAP-Req(ID)
		case 6:		// Receive EAP-Rsp(ID)
			wps_progress = 2;
			break;
		case 7:		// Receive EAP-Req with wrong WSC SMI Vendor Id
		case 8:		// Receive EAPReq with wrong WSC Vendor Type
		case 9:		// Sending EAP-Req(WSC_START)
			wps_progress = 3;
			break;
		case 10:	// Send M1
		case 11:	// Received M1
			wps_progress = 4;
			break;
		case 12:	// Send M2
		case 13:	// Received M2
			wps_progress = 5;
			break;
		case 15: 	// Send M3
		case 16:	// Received M3
			wps_progress = 6;
			break;
		case 17:	// Send M4
		case 18:	// Received M4
			wps_progress = 7;
			break;
		case 19:	// Send M5
		case 20:	// Received M5
			wps_progress = 8;
			break;
		case 21:	// Send M6
		case 22:	// Received M6
			wps_progress = 9;
			break;
		case 23:	// Send M7
		case 24:	// Received M7
			wps_progress = 10;
			break;
		case 25:	// Send M8
		case 26:	// Received M8
			wps_progress = 11;
			break;
		case 27:	// Processing EAP Response (ACK)
		case 28:	// Processing EAP Request (Done)
		case 29:	// Processing EAP Response (Done)
			wps_progress = 12;
			break;
		case 30:	// Sending EAP-Fail
		case 34:	// Configured
			wps_progress = 13;
			break;
	}
	for (i = 0; i <= wps_progress; i++) {
		var block = document.getElementById("block" + i);
		block.innerHTML = clear;
		block.style.backgroundColor = bar_color;
	}
}

function clear_progress_bar()
{
	index = 13;
	var bar_color = "white";
	var clear = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
		
	for (i = 0; i <= index; i++) {
		var block = document.getElementById("block" + i);
		block.innerHTML = clear;
		block.style.backgroundColor = bar_color;
	}
}

function init(f)
{
	cfg2Form(f);
	
	if(wpsenable!='0')
	{
		
		ShowDocumentId("div_wps_status");
		ShowDocumentId("div_wps");
		ShowDocumentId("div_wps_info");
		
		onPINPBCRadioClick(wscM);
		updateclientstatus();
		InitializeTimer_status(3);
	}
	else
	{
		HiddenDocumentId("div_wps_status");
		HiddenDocumentId("div_wps");
		HiddenDocumentId("div_wps_info");
	}
	
}

function WPSCancel( f )
{
	isMenuLock = 0;
	
	f.submit_button.value = "wlan_wps";
	f.action.value = "WPSCancel";
	f.submit();
}


function onPINPBCRadioClick(value)
{
	if(value == 1){
		ShowDocumentId("PINRow");
	}else{
		HiddenDocumentId("PINRow");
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
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=2><b><script type="text/javascript">Capture(share.wlwpswifiprosetup)</script>(WPS)</b>
&nbsp;&nbsp;<tr>
  <td width=150 id="wpsWPS_text">WPS: </td>
  <td width=480><select id="WPSEnable" name="WscModeOption" size="1">
			<option value=0 ><script type="text/javascript">Capture(share.disable)</script></option>
			<option value=7 ><script type="text/javascript">Capture(share.enable)</script></option>
		</select>
  </td>
</tr>
<tr><td colspan=2>
<table id="div_wps_status" name=="div_wps_status" cellPadding=2 border="0" bordercolor=cccccc cellpadding=0 cellspacing=0 width="95%">
<!-- =================  WPS Summary  ================= -->
<tr>
  <td colspan="2"><b><script type="text/javascript">Capture(share.wlwpswpsinfo)</script></b></td>
</tr>
<tr>
  <td width=150><script type="text/javascript">Capture(share.wlwpswpscurstatus)</script>: </td>
  <td><span id="WPSCurrentStatus"> </span> </td>
</tr>
<tr>
  <td ><script type="text/javascript">Capture(share.wlwpswpsconfigured)</script>: </td>
  <td> <span id="WPSConfigured"> </span> </td>
</tr>
<tr>
  <td>WPS SSID: </td>
  <td> <span id="WPSSSID"> </span> </td>
</tr>
<tr>
  <td><script type="text/javascript">Capture(share.wlwpswpsauthmode)</script>: </td>
  <td> <span id="WPSAuthMode"> </span> </td>
</tr>
<tr>
  <td><script type="text/javascript">Capture(share.wlwpswpsencryptype)</script>: </td>
  <td> <span id="WPSEncryptype"> </span> </td> 
</tr>
<tr>
  <td><script type="text/javascript">Capture(share.wlwpswpsdefaultkeyindex)</script>: </td>
  <td> <span id="WPSDefaultKeyIndex"> </span> </td>
</tr>
<tr>
  <td> <span id="WPSKeyType"> </span></td>
  <td> <span id="WPSWPAKey"> </span> </td>
</tr>
<tr>
  <td class="head" id="wpsAPPIN_text"><script type="text/javascript">Capture(share.wlwpswpsappin)</script>: </td>
  <td> <% getPINASP(); %>  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input class=subbutton type=button id="Generate_text" value="Generate" name="GenPIN" onclick=SubmitGenPin(this.form)></td>
	<script type="text/javascript">document.getElementById("Generate_text").value=share.wlwpswpsGenappin</script>
</tr>
<tr>
  <td colspan="2">
		<input class=subbutton type=button id="wpsResetOOB_text" name="submitResetOOB" onclick=ResetOOB(this.form) align="left">
        <script type="text/javascript">document.getElementById("wpsResetOOB_text").value=share.wlwpswpsresetOOB</script>
</tr>
</table>
</td></tr>
<tr><td colspan=2>

<!-- ============================    WPS    ============================ -->
<table id="div_wps" name="div_wps"  border="0" cellPadding=2 cellspacing=0 width="95%" >
<tr><td colspan=2><hr>
<tr>
  <td colspan="2" ><b><script type="text/javascript">Capture(share.wlwpswpsprocessmode)</script></b></td>
</tr>
<tr>
	<td ><script type="text/javascript">Capture(share.wlwpswpsmode)</script><input type=hidden name=WscMode></td>
	<td>
		<input name="PINPBCRadio" id="PINPBCRadio" value="1" type="radio" checked onClick="onPINPBCRadioClick(1)"><font id="wpsPINMode_text"><script type="text/javascript">Capture(share.wlwpspin)</script>&nbsp;</font>
		<input name="PINPBCRadio" id="PINPBCRadio" value="2" type="radio" onClick="onPINPBCRadioClick(2)"><font id="wpsPBCMode_text"><script type="text/javascript">Capture(share.wlwpsbutton)</script> (PBC) &nbsp;</font>
	</td>
</tr>
<tr id="PINRow">
	<td class="head" id="wpsPINNum_text">PIN</td>
	<td>
		<input value="" name="PIN" id="PIN" size="8" maxlength="16" type="text">
	</td>
</tr>
<tr>
	<td colspan="2">
		<input class=subbutton type=button id="wpsPINApply_text" name="submitWPS" align="left" onClick=PINPBCFormCheck(this.form)><script type="text/javascript">document.getElementById("wpsPINApply_text").value=share.wlwpsstart</script>
	</td>
</tr>
</table>
</td></tr>
<br>
<tr><td colspan=2>

<!-- =======================  WPS Info Bar  ======================= -->
<table id="div_wps_info" name="div_wps_info" border="0" cellpadding=2 cellspacing=0 width="95%">
<tr><td colspan=2><hr>
<tbody><tr><td><b>WPS Status</b></font></td></tr>
<tr><td colspan="2"> 
<textarea name="WPSInfo" id="WPSInfo" cols="55" rows="2" wrap="off" readonly="1"></textarea>
</td></tr>
<tr>
  <td>
    <div id="wps_progress_bar">
      <span id="block0">&nbsp;</span><span id="block1">&nbsp;</span><span id="block2">&nbsp;</span><span id="block3">&nbsp;</span><span id="block4">&nbsp;</span><span id="block5">&nbsp;</span><span id="block6">&nbsp;</span><span id="block7">&nbsp;</span><span id="block8">&nbsp;</span><span id="block9">&nbsp;</span><span id="block10">&nbsp;</span><span id="block11">&nbsp;</span><span id="block12">&nbsp;</span><span id="block13">&nbsp;</span>
    </div>
  </td>
    <td align="center"><input class=subbutton type="button" value="Cancel" id="wpsCancel" name="wpsCancel" onClick="WPSCancel(this.form)"></td>
    <script type="text/javascript">document.getElementById("wpsCancel").value=share.wlwpscancel</script>
</tr>
</tbody></table>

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
