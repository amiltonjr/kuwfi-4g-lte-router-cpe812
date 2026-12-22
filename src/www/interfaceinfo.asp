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

</SCRIPT></head><body>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<TR><td colspan=4 align=right>
<SCRIPT>
var __refresh =tailCell( share.sbuttonrefres, "location=cPage" );
document.write(__refresh);
</SCRIPT>
<TR><TD colSpan=4 height=1><hr>
<tr>
<td valign=top>

<TABLE align=center width=100%><TR><TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.statusinterfaceintefsinfolist)</script></b>
<TR><TD>

<IFRAME name=frame12 align=middle marginWidth=1 
                  marginHeight=1 src="interfacetable.asp" frameBorder=0 
                  width=600 height=480 overflow-y:hidden></IFRAME>

</TABLE>
</td>
</tr>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
