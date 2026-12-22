<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("sms_center_number","sms_center_number","<% nvram_get("sms_center_number"); %>" );
addCfg("sms_user_number1", "sms_user_number1","<% nvram_get("sms_user_number1"); %>" ); 
addCfg("sms_user_number2", "sms_user_number2","<% nvram_get("sms_user_number2"); %>" ); 
addCfg("sms_user_number3", "sms_user_number3","<% nvram_get("sms_user_number3"); %>" ); 
addCfg("sms_user_number4", "sms_user_number4","<% nvram_get("sms_user_number4"); %>" ); 
addCfg("sms_user_number5", "sms_user_number5","<% nvram_get("sms_user_number5"); %>" ); 
addCfg("f_sms_inform_enable", "f_sms_inform_enable","<% nvram_get("sms_inform_enable"); %>" ); 
addCfg("sms_conn_msg",	"sms_conn_msg", "<% nvram_get("sms_conn_msg"); %>" );
addCfg("sms_disconn_msg","sms_disconn_msg", "<% nvram_get("sms_disconn_msg"); %>" );
addCfg("f_sms_access_enable","f_sms_access_enable", "<% nvram_get("sms_access_enable"); %>" );
addCfg("sms_conn_access", "sms_conn_access", "<% nvram_get("sms_conn_access"); %>" );
addCfg("sms_disconn_access","sms_disconn_access", "<% nvram_get("sms_disconn_access"); %>" );
addCfg("sms_reboot_access","sms_reboot_access", "<% nvram_get("sms_reboot_access"); %>" );

addCfg("sms_message","sms_message","<% nvram_get("sms_message"); %>" );

<% runtime_var(); %>

function init(f)
{
	cfg2Form(f);
	EnInform(f);
	EnAccess(f);
}



function submitF(f)
{
	if ( f.f_sms_access_enable.checked )
		f.sms_access_enable.value = 1;
	else
		f.sms_access_enable.value = 0;

	if ( f.f_sms_inform_enable.checked )
		f.sms_inform_enable.value = 1;
	else
		f.sms_inform_enable.value = 0;
		
	f.submit_button.value = "sms";

	f.action.value = "Apply";

	f.submit();
}


function EnInform(f)
{
	if ( f.f_sms_inform_enable.checked == false )
	{
		f.sms_conn_msg.disabled = true;
		f.sms_disconn_msg.disabled = true;
		
		HiddenDocumentId("smsconn_info");
		HiddenDocumentId("smsdisconn_info");
	}
	else
	{
		f.sms_conn_msg.disabled = false;
		f.sms_disconn_msg.disabled = false;
		ShowDocumentId("smsconn_info");
		ShowDocumentId("smsdisconn_info");
	}
}

function EnAccess(f)
{
	if ( f.f_sms_access_enable.checked == false )
	{
		f.sms_conn_access.disabled = true;
		f.sms_disconn_access.disabled = true;		
		HiddenDocumentId("smsdisconn_access");
		HiddenDocumentId("smsconn_access");
		HiddenDocumentId("smsreboot_access");
	}
	else
	{
		f.sms_conn_access.disabled = false;
		f.sms_disconn_access.disabled = false;
		ShowDocumentId("smsdisconn_access");
		ShowDocumentId("smsconn_access");
		ShowDocumentId("smsreboot_access");
	}
}

</SCRIPT>
</HEAD>
<body onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=sms_inform_enable>
<input type=hidden name=sms_access_enable>
<input type=hidden name=action value="Apply">

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TR><TD class=titleCell colspan=3>
<script type="text/javascript">Capture(share.smstitle)</script>
<TR><TD width=110 class=textCell><script type="text/javascript">Capture(share.smscenter)</script>
<TD width=250 class=textCell colspan=2><input name=sms_center_number maxLength=17 size=18>
<script type="text/javascript">Capture("&nbsp;" + wan.ethernet.option)</script>
<TR><TD class=textCell><script type="text/javascript">Capture(share.smstargetphone+" 1")</script>
<TD class=textCell colspan=2><input name=sms_user_number1 maxLength=17 size=18>
<TR><TD class=textCell><script type="text/javascript">Capture(share.smstargetphone+" 2")</script>
<TD class=textCell colspan=2><input name=sms_user_number2 maxLength=17 size=18>
<TR><TD class=textCell><script type="text/javascript">Capture(share.smstargetphone+" 3")</script>
<TD class=textCell colspan=2><input name=sms_user_number3 maxLength=17 size=18>
<TR><TD class=textCell><script type="text/javascript">Capture(share.smstargetphone+" 4")</script>
<TD class=textCell colspan=2><input name=sms_user_number4 maxLength=17 size=18>
<TR><TD class=textCell><script type="text/javascript">Capture(share.smstargetphone+" 5")</script>
<TD class=textCell colspan=2><input name=sms_user_number5 maxLength=17 size=18>
<TR><TD colSpan=3 height=10><hr>

<TR><TD class=textCell><script type="text/javascript">Capture(share.smsconndisconn)</script>
<TD class=textCell colspan=2><input type=checkbox name=f_sms_inform_enable value=1 onclick=EnInform(this.form)>
<script type="text/javascript">Capture(share.enable)</script>
<TR id=smsconn_info><TD class=textCell><script type="text/javascript">Capture(share.smsconnectmessage)</script>
<TD class=textCell colspan=2><input name=sms_conn_msg maxLength=180 size=40>
<TR id=smsdisconn_info><TD class=textCell><script type="text/javascript">Capture(share.smsdisconnectmessage)</script>
<TD class=textCell colspan=2><input name=sms_disconn_msg maxLength=180 size=40>

<TR><TD class=textCell><script type="text/javascript">Capture(share.smsaccessconndisconn)</script>
<TD class=textCell colspan=2><input type=checkbox name=f_sms_access_enable value=1 onclick=EnAccess(this.form)>
<script type="text/javascript">Capture(share.enable)</script>
<TR id=smsconn_access><TD class=textCell><script type="text/javascript">Capture(share.smsdialmessage)</script>
<TD class=textCell colspan=2><input name=sms_conn_access maxLength=140 size=40>
<TR id=smsdisconn_access><TD class=textCell><script type="text/javascript">Capture(share.smshangupmessage)</script>
<TD class=textCell colspan=2><input name=sms_disconn_access maxLength=140 size=40>
<TR id=smsreboot_access><TD class=textCell><script type="text/javascript">Capture(share.smsrebootmessage)</script>
<TD class=textCell colspan=2><input name=sms_reboot_access maxLength=140 size=40>

<TR><TD colSpan=3 height=10><hr>

<TR><TD class=textCell><script type="text/javascript">Capture(share.smsmessage)</script>
<TD class=textCell colspan=2><input name=sms_message maxLength=140 size=40>
	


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
