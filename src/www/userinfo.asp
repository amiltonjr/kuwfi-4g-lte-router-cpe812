<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("user_info_enable", "userinfoen", "<% nvram_get("user_info_enable"); %>");

<% runtime_var(); %>

function submitUserInfo(f)
{	
	f.submit_button.value = "userinfo";

	f.action.value = "Apply";

  	f.submit();
}

function CancelThisForm(f)
{
	location="userinfo.asp";
}
function init(f)
{
	cfg2Form(f);	
}
</SCRIPT></head><body onload=init(document.frmSetup);>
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

<TABLE align=center width=100%><TR><TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.statususerusinfomanagement)</script></b>

<TR><TD class=textCell><script type="text/javascript">Capture(share.statususerusinfotatistics)</script>
			<TD class=textCell colspan=2><input type=radio name=user_info_enable value=1 ><script type="text/javascript">Capture(share.enable)</script>
										<input type=radio name=user_info_enable value=0 ><script type="text/javascript">Capture(share.disable)</script>
<TR><TD class=textCell><TD class=textCell align=right colspan=2  >
	<input type=button class=mainbutton name="submitUser" id="share.sbuttonapply" onclick=submitUserInfo(this.form)>
	<input type=button class=mainbutton name="cancel_User" id="share.sbuttoncancle" onclick=CancelThisForm(this.form)>
    <script type="text/javascript">document.getElementById("share.sbuttonapply").value=share.sbuttonapply;document.getElementById("share.sbuttoncancle").value=share.sbuttoncancle</script>
<TR><TD colSpan=3 height=10>&nbsp;<hr>
<TR><TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.statususerusstatisticalinfolist)</script></b>
<IFRAME name=frame12 align=middle marginWidth=1 
                  marginHeight=1 src="usertable.asp" frameBorder=0 
                  width=600 height=610 overflow-y:hidden></IFRAME>								


</TABLE>
</td>
</tr>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
