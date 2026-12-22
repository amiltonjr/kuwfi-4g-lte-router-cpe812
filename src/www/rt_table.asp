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
<tr>
<td valign=top>

<table width=100% border=0 cellspacing=1>
  <tr>
  <td colspan=4 class="titleCell"><b>&nbsp;&nbsp;<script type="text/javascript">Capture(share.rttablerouttab)</script></b></td>
  <td align=right></td></tr><tr>
    <td><div align=center><script type="text/javascript">Capture(share.distip)</script></div></td>
    <td><div align=center><script type="text/javascript">Capture(share.subnetmask)</script></div></td>
    <td><div align=center><script type="text/javascript">Capture(share.nethopaddr)</script></div></td>
    <td><div align=center><script type="text/javascript">Capture(share.rttablehopcount)</script></div></td>
    <td><div align=center><script type="text/javascript">Capture(share.rttableinterf)</script></div></td>
  </tr>
      <% static_route_table(""); %></table>	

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
