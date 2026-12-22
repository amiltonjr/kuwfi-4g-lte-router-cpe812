<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

addCfg("s_ftp_upload","ftp_upload","<% nvram_get("ftp_upload"); %>" );
addCfg("ftp_server", "ftp_server","<% nvram_get("ftp_server"); %>" ); 
addCfg("ftp_username", "ftp_username","<% nvram_get("ftp_username"); %>" ); 
addCfg("ftp_password", "ftp_password","<% nvram_get("ftp_password"); %>" ); 
addCfg("ftp_path", "ftp_path","<% nvram_get("ftp_path"); %>" ); 
addCfg("ftp_port", "ftp_port","<% nvram_get("ftp_port"); %>" ); 
addCfg("ftp_upfreq","ftp_upfreq","<% nvram_get("ftp_upfreq"); %>" );
addCfg("ftp_upfname","ftp_upfname","<% nvram_get("ftp_upfname"); %>" );
addCfg("ftp_schedule", "ftp_schedule","<% nvram_get("ftp_schedule"); %>" );
addCfg("s_ftp_manual","ftp_manual","<% nvram_get("ftp_manual"); %>" );

var schedule="<% nvram_get("ftp_schedule"); %>";
var scheduleArr = schedule.split(';');

if ( scheduleArr.length != 3 ) 
{
	schedule="1111111;00:00;00:00";
	scheduleArr = schedule.split(';');
}

<% runtime_var(); %>

function init(f)
{
	
	if ( scheduleArr[0]=="1111111" )
		f.dayall.checked = true;
	else
	{
		for(i=0; i<7; i++)
		{
			if ( scheduleArr[0].substr(i,1) == "1" )
				f.dayweek[i].checked = true;
			else
				f.dayweek[i].checked = false;	
		}
	} 

	t1 = scheduleArr[1].split(':');
	t2 = scheduleArr[2].split(':');	
	
	if ( Number(t1[0])==0 && Number(t1[1])==0 && Number(t2[0])==0 && Number(t2[1])==0 )
	{
		f.time_range[0].checked = true;
		f.time_range[1].checked = false;
		addCfg("time_range", "time_range", "0");
	}	
	else
	{
		f.time_range[0].checked = false;
		f.time_range[1].checked = true;
		addCfg("time_range", "time_range", "1");
	}

	addCfg("start_hour", "start_hour", t1[0]);
	addCfg("start_min", "start_min", t1[1]);
	
	addCfg("stop_hour", "stop_hour", t2[0]);
	addCfg("stop_min", "stop_min", t2[1]);
	
	cfg2Form(f);

	EnSE(f);
	
}



function submitF(f)
{
    	timerange = 0;
	if (f.time_range[0].checked)
		timerange = 0;
	else
		timerange = 1;
		
	if (timerange == 1)
	{	
		if (Number(f.stop_hour.value) < Number(f.start_hour.value))
		{
			alert(share.alerstarttgreaterthanstopt+"!");
			return;
		}
		if (Number(f.stop_hour.value) == Number(f.start_hour.value))
		{
			if (Number(f.stop_min.value) < Number(f.start_min.value))
			{
				alert(share.alerstarttgreaterthanstopt+"!");
				return;
			}
		}
	}

	f.ftp_server.value = Trim(f.ftp_server.value);

	t = "";
	if ( f.dayall.checked == true )
		t = "1111111";
	else
	{
		for(i=0; i<7; i++)
			if ( f.dayweek[i].checked ) t +="1";
			else t += "0";
	}
	t += ";"
	t += f.start_hour.value + ":" + f.start_min.value;
	t += ";"
	t += f.stop_hour.value + ":" + f.stop_min.value;
	f.ftp_schedule.value = t;

	if ( f.s_ftp_upload.checked )
		f.ftp_upload.value = 1;
	else
		f.ftp_upload.value = 0;
	
	if ( f.s_ftp_manual.checked )
		f.ftp_manual.value = 1;
	else
		f.ftp_manual.value = 0;


	f.submit_button.value = "ftpclient";
	f.action.value = "Apply";
	f.submit(); 
	
}

function EnSE(f)
{
	if ( f.s_ftp_upload.checked == true )
	{
		f.ftp_server.disabled = false;
		f.ftp_username.disabled = false;
		f.ftp_password.disabled = false;
		f.ftp_path.disabled = false;
		f.ftp_upfreq.disabled = false;
		f.ftp_upfname.disabled = false;
		f.time_range[0].disabled = false;
		f.time_range[1].disabled = false;

		f.dayall.disabled = false;

		EnDA(f);
		selectTimeRange(f);
		
	}
	else
	{
		f.ftp_server.disabled = true;
		f.ftp_username.disabled = true;
		f.ftp_password.disabled = true;
		f.ftp_path.disabled = true;
		f.ftp_upfreq.disabled = true;
		f.ftp_upfname.disabled = true;

		f.time_range[0].disabled = true;
		f.time_range[1].disabled = true;

		f.dayall.disabled = true;
		f.start_hour.disabled = true;
		f.start_min.disabled = true;
		f.stop_hour.disabled = true;
		f.stop_min.disabled = true;
		
		for (i=0; i<7; i++ )
			f.dayweek[i].disabled = true;

	}
}

function EnDA(f)
{
	
	if ( f.dayall.checked == true )
	{
		for (i=0; i<7; i++ )
			f.dayweek[i].disabled = true;
	}
	else
	{
		for (i=0; i<7; i++ )
			f.dayweek[i].disabled = false;

	}
}

function selectTimeRange(f)
{
	if (f.time_range[0].checked)
	{
		f.start_hour.disabled = true;
		f.start_min.disabled = true;
		f.stop_hour.disabled = true;
		f.stop_min.disabled = true;
	}
	else
	{
		f.start_hour.disabled = false;
		f.start_min.disabled = false;
		f.stop_hour.disabled = false;
		f.stop_min.disabled = false;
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
<input type=hidden name=ftp_schedule>
<input type=hidden name=ftp_upload>
<input type=hidden name=ftp_manual>
<input type=hidden name=action value="Apply">

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY><TR><TD colspan=2 class=titleCell><FONT color=blue><script type="text/javascript">Capture(share.ftpcmenu)</script>
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.enable)</script><TD class=textCell>
	<input type=checkbox name=s_ftp_upload value=1 onclick=EnSE(this.form)> 
	
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.ftpserver)</script><TD class=textCell>
	<input name=ftp_server maxLength=80 size=17>
	
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.username)</script><TD class=textCell>
	<input name=ftp_username maxLength=40 size=17>
	
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.passwd)</script><TD class=textCell>
	<input name=ftp_password type=password maxLength=40 size=17>
	
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.ftppath)</script><TD class=textCell>
	<input name=ftp_path maxLength=40 size=17>
	
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.ftpport)</script><TD class=textCell>
	<input name=ftp_port maxLength=5 size=5 onchange=PortCheck(this)>

	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.ftpupfreq)</script><TD class=textCell>
	<input name=ftp_upfreq maxLength=8 size=17 >&nbsp;<script type="text/javascript">Capture(share.ftpmsec)</script>

	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.ftpupname)</script><TD class=textCell>
	<input name=ftp_upfname maxLength=40 size=17>

	<TR><TD colspan=2>&nbsp;
	
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.aclaccessday)</script><TD class=textCell>
	<input type=checkbox name=dayall value=1 onclick=EnDA(this.form)>
	<script type="text/javascript">Capture(share.aclaccesseveryday)</script>&nbsp;&nbsp;
	<input type=checkbox name=dayweek >
	<script type="text/javascript">Capture(share.aclaccessSun)</script>&nbsp;
	
	<input type=checkbox name=dayweek >
	<script type="text/javascript">Capture(share.aclaccessMon)</script>&nbsp;

	<input type=checkbox name=dayweek >
	<script type="text/javascript">Capture(share.aclaccessTue)</script>&nbsp;

	<input type=checkbox name=dayweek >
	<script type="text/javascript">Capture(share.aclaccessWed)</script>&nbsp;

	<input type=checkbox name=dayweek >
	<script type="text/javascript">Capture(share.aclaccessThu)</script>&nbsp;

	<input type=checkbox name=dayweek >
	<script type="text/javascript">Capture(share.aclaccessFri)</script>&nbsp;

	<input type=checkbox name=dayweek >
	<script type="text/javascript">Capture(share.aclaccessSat)</script>&nbsp;


	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.qostimerage)</script><TD class=textCell>
	<input type=radio name=time_range value=0 checked onclick=selectTimeRange(this.form)>
	<script type="text/javascript">Capture(share.qosallday)</script>&nbsp;&nbsp;
	
        <input type=radio name=time_range value=1 onclick=selectTimeRange(this.form)>&nbsp;&nbsp;
        <script>	 		
	tmp = '<select name="start_hour">';
	for (i=0; i<24; i++ )
	{
		a = i<10 ? "0"+i : i;
		tmp += '<option value=' +a + '>' + a + '</option>';
	}
	tmp += '</select> :';
 	tmp += '<select name="start_min">';
	for (i=0; i<60; i++ )
	{
		a = i<10 ? "0"+i : i;
		tmp += '<option value=' +a + '>' + a + '</option>';
	}           				
        tmp += '</select>';
	tmp += '&nbsp;&nbsp;' + share.to + '&nbsp;&nbsp;';
        tmp += '<select name="stop_hour">';
        for (i=0; i<24; i++ )
	{
		a = i<10 ? "0"+i : i;
		tmp += '<option value=' +a + '>' + a + '</option>';
	}
	tmp += '</select> :';

        tmp += '<select name="stop_min">';
	for (i=0; i<60; i++ )
	{
		a = i<10 ? "0"+i : i;
		tmp += '<option value=' +a + '>' + a + '</option>';
	}        
        tmp += '</select>';
	document.write(tmp);
	</script>
	
	<TR><TD colspan=2>&nbsp;
	
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.ftpmanual)</script><TD class=textCell>
	<input type=checkbox name=s_ftp_manual value=1>
	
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
