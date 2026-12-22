<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

<% runtime_var(); %>

function init(f)
{
	cfg2Form(f);
}

function submitF(f)
{
	if (f.old_sys_passwd.value != "<% nvram_get("http_passwd"); %>")
	{
		alert(share.stpasswdoldpasswderror);
		return;
	}

	if (f.http_passwd.value != f.new_sys_passwd.value)
	{
		alert(share.alerconfirmpasswdwrong);
		return;
	}
	f.submit_button.value = "st_passwd";
	f.action.value = "Apply";
  	f.submit();
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>

<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<input type=hidden name=SYSPSC value=0>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	

<TABLE width=100% border=0 cellPadding=2 cellSpacing=0>
<TBODY>
<TR><TD class=titleCell colspan=2><B><script type="text/javascript">Capture(share.stpasswdchagewebpasswd)</script></B><TR class=textCell>
<TD align=right>&nbsp;<script type="text/javascript">Capture(share.stpasswdoldpasswd)</script>:&nbsp;<TD class=textCell>&nbsp; 
<input type=password name=old_sys_passwd size=16 maxlength=20>
<TR class=textCell><TD align=right>&nbsp;<script type="text/javascript">Capture(share.stpasswdnewpasswd)</script>:&nbsp;
	<TD class=textCell>&nbsp; 
	<input type=password name=http_passwd size=16 maxlength=20>
	<TR class=textCell><TD align=right>&nbsp;<script type="text/javascript">Capture(share.stpasswdconfirmpasswd)</script>:&nbsp;
		<TD class=textCell>&nbsp;
<input type=password name=new_sys_passwd size=16 maxlength=20>
<TR class=textCell><TD align=right>&nbsp;<TD class=textCell>&nbsp;
	<TR><TD class=noteCell colspan=2><HR> &nbsp;<b><script type="text/javascript">Capture(share.attention)</script>:</b> <script type="text/javascript">Capture(share.stpasswdcasesensitive)</script>.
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
