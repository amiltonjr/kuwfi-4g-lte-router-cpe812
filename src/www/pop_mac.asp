<HTML><HEAD><% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache><TITLE>MAC</TITLE>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT language=JavaScript>


function closePopup()
{
	window.close();
}

function submitF(f)
{
		if (!verifyIP2(f.search_mac_by_ip,share.ipaddrnospace)) return ;
    f.submit_button.value = "acl_mac";
		f.change_action.value = "redirect";
		f.action.value = "SearchMac";

  	f.submit(); 
}
</SCRIPT></HEAD><BODY bgColor=#ffffff leftMargin=0 topMargin=0 MARGINWIDTH=0 MARGINHEIGHT=0 BORDER=0>
<table border=0><tr><td colSpan=3>&nbsp;<tr>
<form name=frmSetup method=get action=apply.cgi>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<td width=30><td width=200 valign=top>
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY>
<TR><TD class=titleCell><script type="text/javascript">Capture(share.popmacmacserch)</script>
<TR><TD class=textCell>
	<script type="text/javascript">Capture(share.ipaddr)</script>: &nbsp;<INPUT name=search_mac_by_ip size=30 maxlength=79>

</TABLE><td width=100 align=right valign=top><p>&nbsp;<p>
<INPUT class=actButton type=button id="serch1" onclick=submitF(this.form)><script type="text/javascript">document.getElementById("serch1").value=share.sbuttonsearc</script><p>
<INPUT class=actButton type=button id="close1" onclick=closePopup()></FORM>
<script type="text/javascript">document.getElementById("close1").value=share.sbuttonclos</script></table>

</BODY></HTML>
