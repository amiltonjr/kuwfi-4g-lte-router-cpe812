<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("conntrack_limit_enable", "conntrack limit", <% nvram_get("conntrack_limit_enable"); %>);

<% runtime_var(); %>

function CancelThisForm(f)
{
	location="sessioninfo.asp";
}

function submitConntrack(f)
{
	var mmm = share.messinvanum;
	var n = 0;
	
	if (f.conntrack_limit_enable[1].checked)
	{
		if (!validNumCheck(f.tcp_conntrack_limit, mmm))
			return;
		if (!validNumCheck(f.udp_conntrack_limit, mmm))
			return;
		if (!validNumCheck(f.icmp_conntrack_limit, mmm))
			return;
	
	}
		
	n = Number(f.tcp_conntrack_limit.value);
	if ( n > 999)
	{
		alert(share.statussessionalertcpmax);
		return;
	}
	n = Number(f.udp_conntrack_limit.value);
	if ( n > 999)
	{
		alert(share.statussessionalerudpmax);
		return;
	}
	n = Number(f.icmp_conntrack_limit.value);
	if ( n > 999)
	{
		alert(share.statussessionalericmpmax);
		return;
	}
	
	
	
	f.submit_button.value = "sessioninfo";

	f.action.value = "Apply";

  f.submit();
}

function enConntrack(f)
{
	if (f.conntrack_limit_enable[0].checked)
	{
		f.tcp_conntrack_limit.disabled = true;
		f.udp_conntrack_limit.disabled = true;
		f.icmp_conntrack_limit.disabled = true;
	}
	else
	{
		f.tcp_conntrack_limit.disabled = false;
		f.udp_conntrack_limit.disabled = false;
		f.icmp_conntrack_limit.disabled = false;
	}
}

function init(f)
{
	var en = <% nvram_get("conntrack_limit_enable"); %>;
	cfg2Form(f);
	if (en == 0)
	{
		f.tcp_conntrack_limit.disabled = true;
		f.udp_conntrack_limit.disabled = true;
		f.icmp_conntrack_limit.disabled = true;
	}
	else
	{
		f.tcp_conntrack_limit.disabled = false;
		f.udp_conntrack_limit.disabled = false;
		f.icmp_conntrack_limit.disabled = false;
	}
	
menuFix();
if(sele_3g=="5")
show_sig_pic("pic",signalstrength);

}
</SCRIPT></head><body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

	
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<TR><td colspan=4 align=right>
<SCRIPT>
var __refresh =tailCell( share.sbuttonrefres, "location=cPage" );
document.write(__refresh);
</SCRIPT>
<TR><TD colSpan=4 height=1><hr>
<tr>
<td valign=top>

<TABLE align=center width=100%>
<TR>
	<TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.statussessionconlimitmanage)</script></b>
<TR>
	<TD class=textCell width=20>
    <TD class=textCell> <input type=radio name=conntrack_limit_enable value=0 onclick=enConntrack(this.form)>&nbsp;&nbsp;<script type="text/javascript">Capture(share.disable)</script>
<TR>
	<TD class=textCell width=20>
    <TD class=textCell> <input type=radio name=conntrack_limit_enable value=1 onclick=enConntrack(this.form)>&nbsp;&nbsp;<script type="text/javascript">Capture(share.enable)</script>

<TR>
	<TD class=textCell width=20>
    <TD class=textCell>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">Capture(share.statussessioneachusermaxtcpcon)</script>	
	<TD class=textCell  width=370><input size=3 maxlength=3 type=text name=tcp_conntrack_limit value="<% nvram_get("tcp_conntrack_limit"); %>">(<script type="text/javascript">Capture(share.statussessionnolimit_0)</script>)
<TR>
	<TD class=textCell width=20>
    <TD class=textCell>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">Capture(share.statussessioneachusermaxudpcon)</script>	
	<TD class=textCell  width=370><input size=3 maxlength=3 type=text name=udp_conntrack_limit value="<% nvram_get("udp_conntrack_limit"); %>">(<script type="text/javascript">Capture(share.statussessionnolimit_0)</script>)
<TR>
	<TD class=textCell width=20>
    <TD class=textCell>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">Capture(share.statussessioneachusermaxicmpcon)</script>	
	<TD class=textCell width=370><input size=3 maxlength=3 type=text name=icmp_conntrack_limit value="<% nvram_get("icmp_conntrack_limit"); %>">(<script type="text/javascript">Capture(share.statussessionnolimit_0)</script>)
<TR>
	<TD class=textCell width=20>
    <TD class=textCell ><td ><p>&nbsp;</p>
    <p>
	<input type=button class=mainbutton name="submitBlk" id="sessionapply" onclick=submitConntrack(this.form)>
	<input type=button class=mainbutton name="cancel_blk" id="sessioncancle" onclick=CancelThisForm(this.form)>
    <script type="text/javascript">document.getElementById("sessionapply").value=share.sbuttonapply;document.getElementById("sessioncancle").value=share.sbuttoncancle</script>
    </p>
<TR>
	<TD colSpan=3 height=10>&nbsp;<hr>	
<TR>
	<TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.statussessionconnumstatisticalinfolist)</script></b>


<IFRAME name=frame12 align=middle marginWidth=1 
                  marginHeight=1 src="sessiontable.asp" frameBorder=0 
                  width=610 height=605 overflow-y:hidden></IFRAME>

</TABLE>
</td>
</tr>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
