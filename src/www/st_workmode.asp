<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
addCfg("BaseMode_Alias", "BaseMode_Alias", <% nvram_get("BaseMode"); %> );

<% runtime_var(); %>

function init(f)
{
	cfg2Form(f);
}

function submitF(f) 
{  		

	if ( f.BaseMode_Alias[0].checked == true )
		f.BaseMode.value=0;
	else if ( f.BaseMode_Alias[1].checked == true )
	{
		f.BaseMode.value=1;
	}
	else if ( f.BaseMode_Alias[2].checked == true )
		f.BaseMode.value=2;
	else if ( f.BaseMode_Alias[3].checked == true )
		f.BaseMode.value=4;
	else
		f.BaseMode.value=0;
	
	f.submit_button.value = "st_workmode";

	f.action.value = "Apply";

	f.submit();
}



</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=BaseMode>
<input type=hidden name=change_action>
<input type=hidden name=submit_button value="">
<input type=hidden name=action value="Apply">

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<tr>
<td valign=top>
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%> 
  <TR>
    <TD class=titleCell colspan=2><font color=blue><B><script type="text/javascript">Capture(share.stbasemode)</script></B></TD>
  </TR>
  <TR><TD class=noteCell colspan=3><hr>
  <TR>
    <TD width=50 class=textCell>&nbsp;&nbsp;<INPUT type=radio name=BaseMode_Alias value=0></TD>
		<TD width=120 class=textCell><script type="text/javascript">Capture(share.stmode_3grouter)</script></TD>
	</TR>	
	<TR>
	  <TD width=50 class=textCell>&nbsp;&nbsp;
		<TD class=blueTitle><script type="text/javascript">Capture(share.stmode_3grouter_note)</script></TD>
	</TR>
	<TR><TD width=50 class=textCell>&nbsp;&nbsp;<TD class=noteCell colspan=2><img src=/images/3G_Router.jpg>
			
  <TR><TD class=noteCell colspan=3><hr>
  <TR>
    <TD width=50 class=textCell>&nbsp;&nbsp;<INPUT type=radio name=BaseMode_Alias value=1></TD>
		<TD width=120 class=textCell><script type="text/javascript">Capture(share.stmode_router)</script></TD>
	</TR>	
	<TR>
	  <TD width=50 class=textCell>&nbsp;&nbsp;
		<TD class=blueTitle><script type="text/javascript">Capture(share.stmode_router_note)</script></TD>
	</TR>
  
	<TR><TD width=50 class=textCell>&nbsp;&nbsp;<TD class=noteCell colspan=2><img src=/images/Router.jpg></TR>
	
	<TR><TD class=noteCell colspan=3><hr>
  <TR>
    <TD width=50 class=textCell>&nbsp;&nbsp;<INPUT type=radio name=BaseMode_Alias value=2></TD>
		<TD width=120 class=textCell><script type="text/javascript">Capture(share.stmode_AP)</script></TD>
	</TR>	
	<TR>
	  <TD width=50 class=textCell>&nbsp;&nbsp;
		<TD class=blueTitle><script type="text/javascript">Capture(share.stmode_AP_note)</script></TD>
	</TR>
	
	<TR><TD width=50 class=textCell>&nbsp;&nbsp;<TD class=noteCell colspan=2><img src=/images/AP.jpg></TR> 
		

	
	<TR><TD class=noteCell colspan=3><hr>
	<TR>
    <TD width=50 class=textCell>&nbsp;&nbsp;<INPUT type=radio name=BaseMode_Alias value=4></TD>
		<TD width=120 class=textCell><script type="text/javascript">Capture(share.stmode_ap_client)</script></TD>
	</TR>	
	<TR>
	  <TD width=50 class=textCell>&nbsp;&nbsp;
		<TD class=blueTitle><script type="text/javascript">Capture(share.stmode_ap_client_note)</script></TD>
	</TR>
  <TR><TD width=50 class=textCell>&nbsp;&nbsp;<TD class=noteCell colspan=2><img src=/images/AP_Client.jpg></TR>  	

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
