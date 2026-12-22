<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("port_vlan1", "port_vlan1", <% nvram_get("port_vlan1"); %>);
addCfg("port_vlan2", "port_vlan2", <% nvram_get("port_vlan2"); %>);
addCfg("port_vlan3", "port_vlan3", <% nvram_get("port_vlan3"); %>);
addCfg("port_vlan4", "port_vlan4", <% nvram_get("port_vlan4"); %>);
addCfg("broadcast_enable", "broadcast_enable", <% nvram_get("broadcast_enable"); %>);
addCfg("broadcast_threshold", "broadcast_threshold", <% nvram_get("broadcast_threshold"); %>);

<% runtime_var(); %>

function init(f)
{
	
	var enable = <% nvram_get("port_mirror_enable"); %>;
	
	
	if (enable == 1)
	{
		f.port_mirror_enable[0].checked=true;
		f.port_mirror_enable[1].checked=false;
		
	}
	else
	{
		f.port_mirror_enable[0].checked=false;
		f.port_mirror_enable[1].checked=true;
		
	}
	
	enable = <% nvram_get("broadcast_enable"); %>;
	if (enable == 1)
		f.broadcast_threshold.disabled = false;
	else
		f.broadcast_threshold.disabled = true;
	
	cfg2Form(f);
}

function selStorm(f)
{
	if (f.broadcast_enable[0].checked)
		f.broadcast_threshold.disabled = false;
	else
		f.broadcast_threshold.disabled = true;
}



function submitF(f) 
{
	
	
	f.submit_button.value = "port_settings";

	f.action.value = "Apply";

	f.submit();
	
}


</SCRIPT>
</HEAD>
<BODY onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<TABLE width=100% cellSpacing=0 cellPadding=1 border=0>
<TR><TD class=titleCell colspan=2>&nbsp;<script type="text/javascript">Capture(share.lanportportmirror)</script>
<TR><TD class=textCell colspan=2> 
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">Capture(share.lanportmirrormess)</script>.
<TR><TD width=5><TD class=textCell><BLOCKQUOTE><input name=port_mirror_enable type=radio value=1>
&nbsp;<script type="text/javascript">Capture(share.enable)</script><BR><input name=port_mirror_enable type=radio value=0>
&nbsp;<script type="text/javascript">Capture(share.disable)</script>

<TR class=textCell><TD colspan=2><HR>	
<tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><TR><TD class=titleCell colspan=2>&nbsp;<script type="text/javascript">Capture(share.lanportvlanport)</script>
<TR><TD width=5><TD class=titleCell	colspan=2><BLOCKQUOTE><script type="text/javascript">Capture(share.lanportport1)</script>:&nbsp;&nbsp;&nbsp;&nbsp;
	<select name=port_vlan1>
		<option value=1>VLAN1</option>
		<option value=2>VLAN2</option>
		<option value=3>VLAN3</option>
		<option value=4>VLAN4</option>
	</select>
<TR><TD width=5><TD class=titleCell	colspan=2><BLOCKQUOTE><script type="text/javascript">Capture(share.lanportport2)</script>:&nbsp;&nbsp;&nbsp;&nbsp;
	<select name=port_vlan2>
		<option value=1>VLAN1</option>
		<option value=2>VLAN2</option>
		<option value=3>VLAN3</option>
		<option value=4>VLAN4</option>
	</select>
<TR><TD width=5><TD class=titleCell	colspan=2><BLOCKQUOTE><script type="text/javascript">Capture(share.lanportport3)</script>:&nbsp;&nbsp;&nbsp;&nbsp;
	<select name=port_vlan3>
		<option value=1>VLAN1</option>
		<option value=2>VLAN2</option>
		<option value=3>VLAN3</option>
		<option value=4>VLAN4</option>
	</select>
<TR><TD width=5><TD class=titleCell	colspan=2><BLOCKQUOTE><script type="text/javascript">Capture(share.lanportport4)</script>:&nbsp;&nbsp;&nbsp;&nbsp;
	<select name=port_vlan4>
		<option value=1>VLAN1</option>
		<option value=2>VLAN2</option>
		<option value=3>VLAN3</option>
		<option value=4>VLAN4</option>
	</select>
<TR class=textCell><TD colspan=2><HR>
<tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><tbody  ><TR><TD class=titleCell colspan=2>&nbsp;<script type="text/javascript">Capture(share.lanportbroadcaststorm)</script>
<TR>
	<TD width=5><TD class=titleCell	colspan=2><BLOCKQUOTE><script type="text/javascript">Capture(share.lanportbroadcaststorm)</script>:
	<input type=radio name=broadcast_enable value=1 onclick=selStorm(this.form)><script type="text/javascript">Capture(share.enable)</script>
<input type=radio name=broadcast_enable value=0 onclick=selStorm(this.form)><script type="text/javascript">Capture(share.disable)</script>
<TR>
	<TD width=5><TD class=titleCell	colspan=2><BLOCKQUOTE><script type="text/javascript">Capture(share.lanportbroadcastthreshold)</script>:&nbsp;
	<input type=text name=broadcast_threshold value='' maxlength=3 size=3 onchange=NumberCheck(this)> &nbsp;(1-255)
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
