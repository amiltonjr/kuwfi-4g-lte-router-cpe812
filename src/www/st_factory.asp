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

function makeSure(f)
{
	if (confirm(share.stfactoryconfirmess1))
	{
	    f.submit_button.value = "st_factory";
			f.action.value = "Restore";
  		f.submit();
	    return true;
	}
	else
	{
        	return false;
	}
}

</SCRIPT></head><body>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Reboot">
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	

<TABLE width=100% border=0 cellPadding=3 cellSpacing=2><TBODY>
<TR><TD class=titleCell><B><script type="text/javascript">Capture(share.stfactoryfactorydefault)</script></B>
<TR><TD class=textCell> <script type="text/javascript">Capture(share.stfactorypushbuttonfacdef)</script><BR>
<TR><TD align=center><INPUT class=bigbutton type=button onclick=javascript:makeSure(this.form); id="facdef"><script type="text/javascript">document.getElementById("facdef").value=share.stfactoryfactorydefault</script>
<BR><TR><TD class=noteCell>
<HR><b><script type="text/javascript">Capture(share.attention)</script>:</b> &nbsp;<script type="text/javascript">Capture(share.stfactorymess1)</script>.</TABLE>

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
