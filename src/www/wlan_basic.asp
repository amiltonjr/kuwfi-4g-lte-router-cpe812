<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("wb_WirelessEnable","WirelessEnable","<% nvram_get("WirelessEnable"); %>" );
addCfg("WirelessMode", "WirelessMode","<% nvram_get("WirelessMode"); %>" ); 
addCfg("SSID1", "SSID1", "<% nvram_get("SSID1"); %>" ); 
addCfg("wb_HideSSID","HideSSID", "<% nvram_get("HideSSID"); %>");
addCfg("Channel","Channel", "<% nvram_get("Channel"); %>");

addCfg("HT_EXTCHA","HT_EXTCHA", "<% nvram_get("HT_EXTCHA"); %>");
addCfg("HT_MCS","HT_MCS", "<% nvram_get("HT_MCS"); %>");
addCfg("HT_BW","HT_BW", "<% nvram_get("HT_BW"); %>");
addCfg("HT_GI","HT_GI", "<% nvram_get("HT_GI"); %>");
//addCfg("HT_TxStream","HT_TxStream", "<% nvram_get("HT_TxStream"); %>");
//addCfg("HT_RxStream","HT_RxStream", "<% nvram_get("HT_RxStream"); %>");

addCfg("HT_40MHZ_INTOLERANT","HT_40MHZ_INTOLERANT", "<% nvram_get("HT_40MHZ_INTOLERANT"); %>");
addCfg("HT_BSSCoexistence","HT_BSSCoexistence", "<% nvram_get("HT_BSSCoexistence"); %>");

<% runtime_var(); %>

var ht_mcs = "<% nvram_get("HT_MCS"); %>";
var fxtxmode = '<% nvram_get("FixedTxMode"); %>'; // ?
var apben = "<% nvram_get("ApClientBridgeEnable"); %>" ;

ChannelList_24G = new Array(14);
ChannelList_24G[0] = "2412MHz (CH 1)";
ChannelList_24G[1] = "2417MHz (CH 2)";
ChannelList_24G[2] = "2422MHz (CH 3)";
ChannelList_24G[3] = "2427MHz (CH 4)";
ChannelList_24G[4] = "2432MHz (CH 5)";
ChannelList_24G[5] = "2437MHz (CH 6)";
ChannelList_24G[6] = "2442MHz (CH 7)";
ChannelList_24G[7] = "2447MHz (CH 8)";
ChannelList_24G[8] = "2452MHz (CH 9)";
ChannelList_24G[9] = "2457MHz (CH 10)";
ChannelList_24G[10] = "2462MHz (CH 11)";
ChannelList_24G[11] = "2467MHz (CH 12)";
ChannelList_24G[12] = "2472MHz (CH 13)";
ChannelList_24G[13] = "2484MHz (CH 14)";

function CreateExtChannelOption(vChannel)
{
	var y = document.createElement('option');

	y.text = ChannelList_24G[1*vChannel - 1];
//	y.value = 1*vChannel;
	y.value = 1;

	var x = document.getElementById("n_extcha");

	try
	{
		x.add(y,null); // standards compliant
	}
	catch(ex)
	{
		x.add(y); // IE only
	}
	if ('<% nvram_get("HT_EXTCHA"); %>')
		x.options[1].selected=true;
	else
		x.options[0].selected=true;
}

function insertExtChannelOption(f)
{
	var wmode = f.WirelessMode.options.selectedIndex;
	var option_length; 
	var CurrentCh;

	if (1*wmode == 3) // b/g/n
		wmode = 5;
	else if (1*wmode == 2) // b/g
		wmode = 0;
	else if ((1*wmode == 0) || (1*wmode == 1))// b, g
		wmode = 1*wmode + 1;
	else
		wmode = 5;
	

	if (1*wmode == 5) // b/g/n
	{
		var x = document.getElementById("n_extcha");
		var length = f.n_extcha.options.length;

		if (length > 1)
		{
			x.selectedIndex = 1;
			x.remove(x.selectedIndex);
		}

		if (1*wmode == 5)
		{
			CurrentCh = f.Channel.value;
			option_length = f.Channel.options.length;

			if ((CurrentCh >=1) && (CurrentCh <= 4))
			{
				x.options[0].text = ChannelList_24G[1*CurrentCh + 4 - 1];
				x.options[0].value = 1*CurrentCh + 4;
			}
			else if ((CurrentCh >= 5) && (CurrentCh <= 7))
			{
				x.options[0].text = ChannelList_24G[1*CurrentCh - 4 - 1];
				x.options[0].value = 0; //1*CurrentCh - 4;
				CurrentCh = 1*CurrentCh;
				CurrentCh += 4;
				CreateExtChannelOption(CurrentCh);
			}
			else if ((CurrentCh >= 8) && (CurrentCh <= 9))
			{
				x.options[0].text = ChannelList_24G[1*CurrentCh - 4 - 1];
				x.options[0].value = 0; //1*CurrentCh - 4;

				if (option_length >=14)
				{
					CurrentCh = 1*CurrentCh;
					CurrentCh += 4;
					CreateExtChannelOption(CurrentCh);
				}
			}
			else if (CurrentCh == 10)
			{
				x.options[0].text = ChannelList_24G[1*CurrentCh - 4 - 1];
				x.options[0].value = 0; //1*CurrentCh - 4;

				if (option_length > 14)
				{
					CurrentCh = 1*CurrentCh;
					CurrentCh += 4;
					CreateExtChannelOption(CurrentCh);
				}
			}
			else if (CurrentCh >= 11)
			{
				x.options[0].text = ChannelList_24G[1*CurrentCh - 4 - 1];
				x.options[0].value = 0; //1*CurrentCh - 4;
			}
			else
			{
				x.options[0].text = "Auto Select";
				x.options[0].value = 0;
			}
		}
	}
}

function wirelessModeChange(f)
{
	var wmode;
   	
	wmode = f.WirelessMode.options.selectedIndex;

	if (1*wmode == 3) 	// b/g/n
		wmode = 5;
	else if (1*wmode == 2) 	// b/g
		wmode = 0;
	else if ((1*wmode == 0) || (1*wmode == 1))// b, g
		wmode = 1*wmode + 1;
	else
		wmode = 5;

	wmode = 1*wmode;
	
	if ( (wmode == 0) || (wmode == 2) || (wmode == 3) || (wmode == 1) )
	{
		HiddenDocumentId("div_11n");
	}
	
	//ABG Rate
	if ((wmode == 0) || (wmode == 2) || (wmode == 3))
	{
		ht_mcs = 1*ht_mcs;
		f.abg_rate.options.length = 0;
		f.abg_rate.options[0] = new Option("Auto", "0");
		f.abg_rate.options[1] = new Option("1 Mbps", "1");
		f.abg_rate.options[2] = new Option("2 Mbps", "2");
		f.abg_rate.options[3] = new Option("5.5 Mbps", "5");
		f.abg_rate.options[4] = new Option("6 Mbps", "6");
		f.abg_rate.options[5] = new Option("9 Mbps", "9");
		f.abg_rate.options[6] = new Option("11 Mbps", "11");
		f.abg_rate.options[7] = new Option("12 Mbps", "12");
		f.abg_rate.options[8] = new Option("18 Mbps", "18");
		f.abg_rate.options[9] = new Option("24 Mbps", "24");
		f.abg_rate.options[10] = new Option("36 Mbps", "36");
		f.abg_rate.options[11] = new Option("48 Mbps", "48");
		f.abg_rate.options[12] = new Option("54 Mbps", "54");
		if (fxtxmode == "CCK" || fxtxmode == "cck") {
			if (ht_mcs == 0)
				f.abg_rate.options.selectedIndex = 1;
			else if (ht_mcs == 1)
				f.abg_rate.options.selectedIndex = 2;
			else if (ht_mcs == 2)
				f.abg_rate.options.selectedIndex = 3;
			else if (ht_mcs == 3)
				f.abg_rate.options.selectedIndex = 6;
			else
				f.abg_rate.options.selectedIndex = 0;
		}
		else {
			if (ht_mcs == 0)
				f.abg_rate.options.selectedIndex = 4;
			else if (ht_mcs == 1)
				f.abg_rate.options.selectedIndex = 5;
			else if (ht_mcs == 2)
				f.abg_rate.options.selectedIndex = 7;
			else if (ht_mcs == 3)
				f.abg_rate.options.selectedIndex = 8;
			else if (ht_mcs == 4)
				f.abg_rate.options.selectedIndex = 9;
			else if (ht_mcs == 5)
				f.abg_rate.options.selectedIndex = 10;
			else if (ht_mcs == 6)
				f.abg_rate.options.selectedIndex = 11;
			else if (ht_mcs == 7)
				f.abg_rate.options.selectedIndex = 12;
			else
				f.abg_rate.options.selectedIndex = 0;
		}

		ShowDocumentId("div_abg_rate");
		f.abg_rate.disabled = false;
	}
	else if (wmode == 1) // b
	{
		ht_mcs = 1*ht_mcs;
		f.abg_rate.options.length = 0;
		f.abg_rate.options[0] = new Option("Auto", "0");
		f.abg_rate.options[1] = new Option("1 Mbps", "1");
		f.abg_rate.options[2] = new Option("2 Mbps", "2");
		f.abg_rate.options[3] = new Option("5.5 Mbps", "5");
		f.abg_rate.options[4] = new Option("11 Mbps", "11");
		if (ht_mcs == 0)
			f.abg_rate.options.selectedIndex = 1;
		else if (ht_mcs == 1)
			f.abg_rate.options.selectedIndex = 2;
		else if (ht_mcs == 2)
			f.abg_rate.options.selectedIndex = 3;
		else if (ht_mcs == 3)
			f.abg_rate.options.selectedIndex = 4;
		else
			f.abg_rate.options.selectedIndex = 0;

		ShowDocumentId("div_abg_rate");
		f.abg_rate.disabled = false;
	}
	else if (wmode == 5) // b/g/n
	{
		HiddenDocumentId("div_abg_rate");
		f.abg_rate.disabled = true;
		ShowDocumentId("div_11n");
		
		insertExtChannelOption(f);			
	}
}


function Channel_BandWidth_onClick(f)
{
	var w_mode = f.WirelessMode.options.selectedIndex;

	if (f.HT_BW[0].checked == true)
	{
		document.getElementById("extension_channel").style.visibility = "hidden";
		document.getElementById("extension_channel").style.display = "none";
		f.n_extcha.disabled = true;
	}
	else
	{
		document.getElementById("extension_channel").style.visibility = "visible";
		document.getElementById("extension_channel").style.display = style_display_on();
		if ( basemode == "4" )
			f.n_extcha.disabled = true;
		else
			f.n_extcha.disabled = false;
	}
}

function ChannelOnChange(f)
{

	if (f.HT_BW[1].checked == true)
	{
		var w_mode = f.WirelessMode.options.selectedIndex;

		if (1*w_mode == 3) // b/g/n
			w_mode = 5;
		else if (1*w_mode == 2) // b/g
			w_mode = 0;
		else if ((1*w_mode == 0) || (1*w_mode == 1))// b, g
			w_mode = 1*w_mode + 1;
		else
			w_mode = 5;

		
		if (1*w_mode == 5)
		{
			if (f.HT_BW[1].checked == true)
			{
				document.getElementById("extension_channel").style.visibility = "visible";
				document.getElementById("extension_channel").style.display = style_display_on();
				f.n_extcha.disabled = false;
			}

			if (f.Channel.options.selectedIndex == 0)
			{
				document.getElementById("extension_channel").style.visibility = "hidden";
				document.getElementById("extension_channel").style.display = "none";
				f.n_extcha.disabled = true;
			}
		}
	}

	insertExtChannelOption(f);
}


function init(f)
{
	var wm = "<% nvram_get("WirelessMode"); %>" ;
  
	cfg2Form(f);

	if ( wm == "1" ) // b
		f.WirelessMode.options.selectedIndex = 0;
	else if ( wm == "4" ) // g
		f.WirelessMode.options.selectedIndex = 1;
	else if ( wm == "0" ) // bg
		f.WirelessMode.options.selectedIndex = 2;
	else // b/g/n
		f.WirelessMode.options.selectedIndex = 3; 
		
	wirelessModeChange(f);	
	Channel_BandWidth_onClick(f);
	insertExtChannelOption(f);
	
	if ( basemode == "4" || (basemode=="2" && apben=="1")  )
	{
		f.Channel.disabled = true;
		f.n_extcha.disabled = true;
	}
	
}



function submitF(f)
{
	form2Cfg(f);
	
	if (f.wb_WirelessEnable.checked)
		f.WirelessEnable.value=1;
	else
		f.WirelessEnable.value=0;
		
	if (f.wb_HideSSID.checked)
		f.HideSSID.value=1;
	else
		f.HideSSID.value=0;
	
	if ( f.WirelessMode.options.selectedIndex>=0 || f.WirelessMode.options.selectedIndex<=2 )
	{
		if ( f.WirelessMode.options.selectedIndex==0 )
		{
			if ( f.abg_rate.options.selectedIndex == 1 )
				f.HT_MCS.value = 0;
			else if ( f.abg_rate.options.selectedIndex == 2 )
				f.HT_MCS.value = 1;
			else if ( f.abg_rate.options.selectedIndex == 3 )
				f.HT_MCS.value = 2;
			else if ( f.abg_rate.options.selectedIndex == 4 )
				f.HT_MCS.value = 3;
			else
				f.HT_MCS.value = 33;
		}
		else
		{
			if ( f.abg_rate.options.selectedIndex==1 || f.abg_rate.options.selectedIndex==2 || f.abg_rate.options.selectedIndex==3 || f.abg_rate.options.selectedIndex==6 )
			{			
				f.FixedTxMode.value="CCK";
				if (f.abg_rate.options.selectedIndex == 1 )
					f.HT_MCS.value = 0;
				else if (f.abg_rate.options.selectedIndex == 2 )
					f.HT_MCS.value = 1;
				else if (f.abg_rate.options.selectedIndex == 3 )
					f.HT_MCS.value = 2;
				else if (f.abg_rate.options.selectedIndex == 6 )
					f.HT_MCS.value = 3;
			}
			else
			{
				f.FixedTxMode.value="";

				if ( f.abg_rate.options.selectedIndex == 4 )
					f.HT_MCS.value = 0;
				else if ( f.abg_rate.options.selectedIndex == 5 )
					f.HT_MCS.value = 1;
				else if ( f.abg_rate.options.selectedIndex == 7 )
					f.HT_MCS.value = 2;
				else if ( f.abg_rate.options.selectedIndex == 8 )
					f.HT_MCS.value = 3;
				else if ( f.abg_rate.options.selectedIndex == 9 )
					f.HT_MCS.value = 4;
				else if ( f.abg_rate.options.selectedIndex == 10 )
					f.HT_MCS.value = 5;
				else if ( f.abg_rate.options.selectedIndex == 11 )
					f.HT_MCS.value = 6;
				else if ( f.abg_rate.options.selectedIndex == 12 )
					f.HT_MCS.value = 7;
				else 
					f.HT_MCS.value = 33;
				
					
			}
		}

	}

	f.submit_button.value = "wlan_basic";

	f.action.value = "Apply";

  	f.submit();
}

</SCRIPT>
</HEAD>
<body onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=WirelessEnable>
<input type=hidden name=HideSSID>
<input type=hidden name=FixedTxMode>
<input type=hidden name=action value="Apply">		
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=3><b><script type="text/javascript">Capture(share.wlbasicwlsetup)</script></b>
<TR><TD class=textCell><script type="text/javascript">Capture(share.wlbasicwlenable)</script><TD class=textCell colspan=2><input type=checkbox name="wb_WirelessEnable">


	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wlbasicmode802_11)</script><TD class=textCell colspan=2>
	<select name="WirelessMode"  onChange="wirelessModeChange(this.form)" >
        <option value=1><script type="text/javascript">Capture(share.wlmode11b)</script></option>
        <option value=4><script type="text/javascript">Capture(share.wlmode11g)</script></option>
        <option value=0><script type="text/javascript">Capture(share.wlmode11bg)</script></option>
        <option value=9><script type="text/javascript">Capture(share.wlmode11bgn)</script></option>
</select>
	<TR><TD class=textCell><script type="text/javascript">Capture(share.wlbasicwlssid)</script><TD class=textCell colspan=2>
	<input name=SSID1 type=text  size="14" maxlength="32">
	
<TR><TD class=textCell><script type="text/javascript">Capture(share.wlbasichidessid)</script><TD class=textCell colspan=2>
<input name="wb_HideSSID" type="checkbox">

<TR><TD class=textCell><script type="text/javascript">Capture(share.wlbasicwlchannel)</script><TD class=textCell colspan=2>
<select name="Channel"  id="Channel" onChange="ChannelOnChange(this.form)" >
<option value="0"  ><script type="text/javascript">Capture(share.wlbasicautochoose)</script></option>
<option value="1"  >2412MHz (CH 1)</option>
<option value="2"  >2417MHz (CH 2)</option>
<option value="3"  >2422MHz (CH 3)</option>
<option value="4"  >2427MHz (CH 4)</option>
<option value="5"  >2432MHz (CH 5)</option>
<option value="6"  >2437MHz (CH 6)</option>
<option value="7"  >2442MHz (CH 7)</option>
<option value="8"  >2447MHz (CH 8)</option>
<option value="9"  >2452MHz (CH 9)</option>
<option value="10" >2457MHz (CH 10)</option>
<option value="11" >2462MHz (CH 11)</option>
<option value="12" >2467MHz (CH 12)</option>
<option value="13" >2472MHz (CH 13)</option>
</select>             
<tr id="div_abg_rate" name="div_abg_rate">
    <td><font id="basicRate"><script type="text/javascript">Capture(share.wlbasictransrate)</script></font></td>
    <td>
       <select name="abg_rate" size="1">
       </select>
    </td>
</tr>

 <!-- ================================= HT ============================== -->
 <TR><TD colspan=3>
 <table id="div_11n" name="div_11n"  width=100% cellSpacing=0 cellPadding=1 border=0 style="display:none">
           
             <tr  name="extension_channel" id="extension_channel">
               <td  id="basicHTExtChannel"><script type="text/javascript">Capture(share.wlbasichtchannel)</script></td>
               <td>
                 <select id="n_extcha" name="HT_EXTCHA" size="1">
                 <option value=1 selected>1</option>
                 </select>
               </td>
             </tr>
             <tr id="htMcsRow">
               <td width=150><script type="text/javascript">Capture(share.wlbasichttsrate)</script></td>
               <td>
                 <select name="HT_MCS" size="1">
                 <option value = 33><script type="text/javascript">Capture(share.wlbasicautochoose)</script></option>
                 <option value = 0>0</option>
                 <option value = 1>1</option>
                 <option value = 2>2</option>
                 <option value = 3>3</option>
                 <option value = 4>4</option>
                 <option value = 5>5</option>
                 <option value = 6>6</option>
                 <option value = 7>7</option>
                 <option value = 8>8</option>
                 <option value = 9>9</option>
                 <option value = 10>10</option>
                 <option value = 11>11</option>
                 <option value = 12>12</option>
                 <option value = 13>13</option>
                 <option value = 14>14</option>
                 <option value = 15>15</option>
                 <option value = 32>32</option>
                 </select>
               </td>
             </tr>
             <tr  id="htChannelBwRow">
               <td  width=150 id="basicHTChannelBW"><script type="text/javascript">Capture(share.wlbasichtchannelbw)</script></td>
               <td >
                 <input type=radio name=HT_BW value="0" onClick="Channel_BandWidth_onClick(this.form)" checked>&nbsp;20&nbsp;
                 <input type=radio name=HT_BW value="1" onClick="Channel_BandWidth_onClick(this.form)">&nbsp;20/40
               </td> 
             </tr>
             <tr id="htGuardIntervalRow">
               <td width=150 id="basicHTGI"><script type="text/javascript">Capture(share.wlbasichtguardinterval)</script></td>
               <td >
                 <input type=radio class="radio" name=HT_GI value="0" checked><font id="basicHTLongGI">&nbsp;<script type="text/javascript">Capture(share.wlbasiclong)</script>&nbsp;</font>
                 <input type=radio class="radio" name=HT_GI value="1"><font id="basicHTAutoGI">&nbsp;<script type="text/javascript">Capture(share.auto)</script></font>
               </td>
             </tr>
	     <tr>
               <td width=150><script type="text/javascript">Capture(share.wlbasicCoexistence)</script></td>
               <td >
                 <input type=radio class="radio" name=HT_BSSCoexistence value="0">&nbsp;<script type="text/javascript">Capture(share.disable)</script>&nbsp;
                 <input type=radio class="radio" name=HT_BSSCoexistence value="1">&nbsp;<script type="text/javascript">Capture(share.enable)</script>
               </td>
             </tr>
	     <tr>
               <td width=150><script type="text/javascript">Capture(share.wlbasicIntolerant)</script></td>
               <td >
                 <input type=radio class="radio" name=HT_40MHZ_INTOLERANT value="0">&nbsp;<script type="text/javascript">Capture(share.disable)</script>&nbsp;
                 <input type=radio class="radio" name=HT_40MHZ_INTOLERANT value="1">&nbsp;<script type="text/javascript">Capture(share.enable)</script>
               </td>
             </tr>

              <tr>
<!--    <td id="basicHTTxStream"><script type="text/javascript">Capture(share.wlbasichttxstream)</script></td>
    <td>
      <select name=HT_TxStream size="1">
	<option value = 1>1</option>
	<option value = 2>2</option>
      </select>
    </td>
  </tr>
  <tr>
    <td id="basicHTRxStream"><script type="text/javascript">Capture(share.wlbasichtrxstream)</script></td>
    <td>
      <select name=HT_RxStream size="1">
	<option value = 1>1</option>
	<option value = 2>2</option>
      </select>
    </td>
  </tr>
-->             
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
