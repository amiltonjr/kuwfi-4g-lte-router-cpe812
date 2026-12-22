<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg('FragThreshold','FragThreshold','<% nvram_get("FragThreshold"); %>');
addCfg('RTSThreshold','RTSThreshold','<% nvram_get("RTSThreshold"); %>');
addCfg('BeaconPeriod','BeaconPeriod','<% nvram_get("BeaconPeriod"); %>');
addCfg('DtimPeriod','DtimPeriod','<% nvram_get("DtimPeriod"); %>');
addCfg('TxPower','TxPower','<% nvram_get("TxPower"); %>');
addCfg('BGProtection','BGProtection','<% nvram_get("BGProtection"); %>');
addCfg('M2UEnabled','M2UEnabled','<% nvram_get("M2UEnabled"); %>');

<% runtime_var(); %>

function init(f)
{
	cfg2Form(f);	
}

function number_check(v) {
var m = share.messinvanum+".";
var t = /^\d+$/;
if (!t.test(v))
{
alert(m) ;

return 0;
}
return 1 ;
}

function submitF(f)
{
	form2Cfg(f);
	
	if (!number_check(f.FragThreshold.value))
	{
		document.getElementsByName('FragThreshold')[0].select();
		return;
	}
	if (!number_check(f.RTSThreshold.value))
	{
		document.getElementsByName('RTSThreshold')[0].select();
		return;
	}
	if (!number_check(f.BeaconPeriod.value))
	{
		document.getElementsByName('BeaconPeriod')[0].select();
		return;
	}
	if (!number_check(f.DtimPeriod.value))
	{
		document.getElementsByName('DtimPeriod')[0].select();
		return;
	}
	if (!number_check(f.TxPower.value))
	{
		document.getElementsByName('TxPower')[0].select();
		return;
	}
	
	if (Number(f.FragThreshold.value)<256 || Number(f.FragThreshold.value)>2346)
	{
		document.getElementsByName('FragThreshold')[0].select();
		return;
	}
	if (Number(f.RTSThreshold.value)<1 || Number(f.RTSThreshold.value)>2347)
	{
		document.getElementsByName('RTSThreshold')[0].select();
		return;
	}
	if (Number(f.BeaconPeriod.value)<20 || Number(f.BeaconPeriod.value)>999)
	{
		document.getElementsByName('BeaconPeriod')[0].select();
		return;
	}
	if (Number(f.DtimPeriod.value)<1 || Number(f.DtimPeriod.value)>255)
	{
		document.getElementsByName('DtimPeriod')[0].select();
		return;
	}
	if (Number(f.TxPower.value)<1 || Number(f.TxPower.value)>100)
	{
		document.getElementsByName('TxPower')[0].select();
		return;
	}
	
	f.submit_button.value = "wlan_advanced";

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

<input type=hidden name=action value="Apply">		
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=3><b> <script type="text/javascript">Capture(share.wladvancedwladvancesetup)</script></B>
	&nbsp;&nbsp;<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.wladvancedfragthreshold)</script><TD class=textCell colspan=2>
	<input name="FragThreshold" type="text" size="4" maxlength="4">&nbsp;(256-2346)
	&nbsp;&nbsp;<TR><TD class=textCell><script type="text/javascript">Capture(share.wladvancedrtsthreshold)</script><TD class=textCell colspan=2>
	<input name="RTSThreshold" type="text"   size="4" maxlength="4">&nbsp;(1-2347)

&nbsp;&nbsp;<TR><TD class=textCell><script type="text/javascript">Capture(share.wladvancedbeaconperiod)</script><TD class=textCell colspan=2>
<input name="BeaconPeriod" type="text"   size="4" maxlength="4">&nbsp;(20-999)

&nbsp;&nbsp;<TR><TD class=textCell><script type="text/javascript">Capture(share.wladvanceddtimperiod)</script><TD class=textCell colspan=2>
<input name="DtimPeriod" type="text"  size="4" maxlength="4">&nbsp;(1-255)

&nbsp;&nbsp;<TR><TD class=textCell><script type="text/javascript">Capture(share.wladvancedtxpower)</script><TD class=textCell colspan=2>
<input name="TxPower" type="text"   size="4" maxlength="4">&nbsp;(1-100)

&nbsp;&nbsp;<TR><TD class=textCell><script type="text/javascript">Capture(share.wladvancedBGprotection)</script><TD class=textCell colspan=2>
<input name="BGProtection" type="radio"  value=0 ><script type="text/javascript">Capture(share.auto)</script>
<input name="BGProtection" type="radio"  value=1 ><script type="text/javascript">Capture(share.wladvancedope)</script>
<input name="BGProtection" type="radio"  value=2 ><script type="text/javascript">Capture(share.wladvancedclos)</script>

<tr> 
    <td ><script type="text/javascript">Capture(share.wladvancedmb2ub)</script></td>
    <td>
      <input type=radio name="M2UEnabled" value="1"><script type="text/javascript">Capture(share.enable)</script> 
      <input type=radio name="M2UEnabled" value="0"><script type="text/javascript">Capture(share.disable)</script>
    </td>
  </tr>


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
