<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

<% runtime_var(); %>

sData="<% sys_current_time(""); %>";


function init(f) 
{
	cfg2Form(f);
}

function preClear(f) 
{
  f.submit_button.value = "status_logs";
  f.submit();
  

}
function preDownload(f) {
   
}
</SCRIPT>
</HEAD>
<body onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="ClearLogs">
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<TABLE cellSpacing=2 cellPadding=3 border=0 width=100%><TBODY><TR><TD class=titleCell><b><script type="text/javascript">Capture(share.statuslogloginfo)</script></b>
<TR><TD bordercolor=3 class=textCell>
<table width=488 border=0><tr><td width=478><textarea rows=20 cols=80 style='font-size:12px;' readonly><% dumplogs(""); %></textarea>
</table></TABLE><BR>
<TABLE width=100% border=0 cellPadding=3 cellSpacing=0><TBODY>
<TR valign=top><TD width=88 class=noteCell><b> <script type="text/javascript">Capture(share.shareinternettime)</script></b><TD class=noteCell><SCRIPT language=JavaScript>
                document.write(sData);
		     </SCRIPT></TABLE>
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
