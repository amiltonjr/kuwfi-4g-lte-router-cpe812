<HTML>
<HEAD><title>3G Router</title>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("at_cmd", "at_cmd", '<% show_oldatcmd(); %>' );
<% runtime_var(); %>

function init(f)
{
	
	cfg2Form(f);
	
}

function submitF(f) 
{             

	f.submit_button.value = "st_at";
	f.action.value = "InputAtCmd";
	f.submit();
}

document.onkeydown=function(e)
{                
	var e=e||event; 
	var currKey=e.keyCode||e.which||e.charCode; 
	if(currKey==13)
	{
	        document.getElementById("submitButton").click();   
	        return false;                               
	}
}

</SCRIPT>
</HEAD>
<BODY onload=init(document.frmSetup)>
</head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="InputAtCmd">
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY>
  	<TR>
  	  <TD colspan="2" class=titleCell><font color=blue><B><script type="text/javascript">Capture(share.atinfo)</script></B></TD>
  	  </TR>
   	<TR class="textCell">
   	  <TD><script type="text/javascript">Capture(share.atcmdinput)</script></TD>
   	  <TD class=textCell><input name="at_cmd" type="text" size="45" maxlength="60"></TD>
 	  </TR>
   	<TR class="textCell">
   	  <TD><script type="text/javascript">Capture(share.atcmddev)</script></TD>
   	  <TD><% show_hotplug_3gdevice( ); %></TD>
 	  </TR>
   	
   	<TR class="textCell">
   	  <TD colspan="2">
   	    <script type="text/javascript">Capture(share.atcmdoutput)</script></TD>
   	  </TR>
   	<TR class="textCell">
   	  <TD colspan="2"><textarea rows=12 cols=86 style='font-size:12px;' readonly ><% atcmdout(""); %></textarea>
   	  </TD>
   	  </TR>
   	
</TBODY></TABLE>	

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
