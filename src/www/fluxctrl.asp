<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("flux3g_enable","flux3g_enable","<% nvram_get("flux3g_enable"); %>");
addCfg("flux_monthlimit","flux_monthlimit","<% nvram_get("flux_monthlimit"); %>");
addCfg("flux_monthalarm","flux_monthalarm","<% nvram_get("flux_monthalarm"); %>");
addCfg("flux_tradedate","flux_tradedate","<% nvram_get("flux_tradedate"); %>");
addCfg("flux3g_alarm","flux3g_alarm","<% nvram_get("flux3g_alarm"); %>");
addCfg("flux_currestday","flux_currestday", "<% nvram_get("flux_currestday"); %>");
addCfg("flux_monthrestday","flux_monthrestday", "<% nvram_get("flux_monthrestday"); %>");

<% runtime_var(); %>

function init(f)
{
	cfg2Form(f);
	EnElements(f);
}

function number_check(v) {
var m = share.messinvanum+".";
var t = /^\d+\.?\d*$/;
if (!t.test(v))
{
alert(m) ;

return 0;
}
return 1 ;
}

function submitF(f) 
{

	if (f.wb_fluxflush.checked)
	{
		f.flux_monthused.value = 0;
		f.flux_current.value = 0;
		f.flux_currestday.value = "";
		f.flux_monthrestday.value = "";
	}
	
	if ( f.flux3g_enable[1].checked == true )
	{
		if (!number_check(f.flux_monthlimit.value))
		{
			document.getElementsByName('flux_monthlimit')[0].select();
			return;
		}
		if (!number_check(f.flux_monthalarm.value))
		{
			document.getElementsByName('flux_monthalarm')[0].select();
			return;
		}
		if (!number_check(f.flux_tradedate.value))
		{
			document.getElementsByName('flux_tradedate')[0].select();
			return;
		}
		if (!number_check(f.flux_current.value))
		{
			document.getElementsByName('flux_current')[0].select();
			return;
		}
		if (!number_check(f.flux_monthused.value))
		{
			document.getElementsByName('flux_monthused')[0].select();
			return;
		}
		
		if (Number(f.flux_tradedate.value)<1 || Number(f.flux_tradedate.value)>31)
		{
			document.getElementsByName('flux_tradedate')[0].select();
			return;
		}
	}
		
	f.submit_button.value = "fluxctrl";
	f.action.value = "Apply";
  	f.submit();
}

function EnElements(f)
{
	if ( f.flux3g_enable[0].checked == true )
	{
		f.flux_monthlimit.disabled = true;
		f.flux_monthalarm.disabled = true;
		f.flux_tradedate.disabled = true;
		f.flux3g_alarm[0].disabled = true;
		f.flux3g_alarm[1].disabled = true;
	}
	else
	{
		f.flux_monthlimit.disabled = false;
		f.flux_monthalarm.disabled = false;
		f.flux_tradedate.disabled = false;
		f.flux3g_alarm[0].disabled = false;
		f.flux3g_alarm[1].disabled = false;
	}
}


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=flux_currestday>
<input type=hidden name=flux_monthrestday>
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY><TR><TD colspan=2 class=titleCell><script type="text/javascript">Capture(share.fluxsetting)</script>
<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.fluxsetting)</script>
<TD class=textCell>
	<input type=radio name=flux3g_enable value=0 onclick=EnElements(this.form)> &nbsp;<script type="text/javascript">Capture(share.disable)</script> 
	<input type=radio name=flux3g_enable value=1 onclick=EnElements(this.form)> &nbsp;<script type="text/javascript">Capture(share.enable)</script> 
	<TR><TD class=textCell>&nbsp;<TD class=textCell>&nbsp;
	<TR><TD class=textCell><script type="text/javascript">Capture(share.fluxlimitmonth)</script><TD class=textCell>
	<input name=flux_monthlimit maxlength=6 size=6> &nbsp;MB 
	<TR><TD class=textCell><script type="text/javascript">Capture(share.fluxalarmmonth)</script><TD class=textCell>
	<input name=flux_monthalarm maxlength=3 size=6>&nbsp; % 
	<TR><TD class=textCell><script type="text/javascript">Capture(share.fluxdatecalc)</script><TD class=textCell>
	<input name=flux_tradedate maxlength=2 size=2>&nbsp; (1 - 31)
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.fluxoverflow)</script>
	<TD class=textCell>
	<input type=radio name=flux3g_alarm value=0 > &nbsp;<script type="text/javascript">Capture(share.disable)</script> 
	<input type=radio name=flux3g_alarm value=1 > &nbsp;<script type="text/javascript">Capture(share.enable)</script> 
	<TR><TD colspan=2>&nbsp;
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.fluxcurrent)</script>
	<TD class=textCell>
	<script>
		var flux = parseFloat(Number("<% nvram_get("flux_current"); %>")/(1024*1024)).toFixed(2);
		var c = "<input name=flux_current maxlength=6 size=6 value=" + flux + ">";
		document.write( c + '&nbsp;MB&nbsp;' + "<% getFluxcurDate(); %>" ); 
		
	</script>
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.fluxstmonthused)</script>
	<TD class=textCell>
	<script>
		var flux = parseFloat(Number("<% nvram_get("flux_monthused"); %>")/(1024*1024)).toFixed(2);
		var m = "<input name=flux_monthused maxlength=6 size=6 value=" + flux + " >";
		document.write( m + '&nbsp;MB&nbsp;' + "<% getFluxmonthDate(); %>"); 
	</script>
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.fluxflush)</script>
	<TD class=textCell><input type=checkbox name="wb_fluxflush">
	</TABLE>
</td>
</tr>
<TR><td>&nbsp;
<TR><td>&nbsp;	
<TR><td><font color=red><script type="text/javascript">Capture(share.fluxnote)</script></font>
<SCRIPT>
DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script> 
</BODY></HTML>
