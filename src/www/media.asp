<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
lanIP="<% nvram_get("lan_ipaddr"); %>"
audioP="<% nvram_get("rtsp_sound_port"); %>";
videoP="<% nvram_get("video_port"); %>";

addCfg("audio_enable", "audio_enable", "<% nvram_get("audio_enable"); %>" );
addCfg("rtsp_sound_port","rtsp_sound_port",<% nvram_get("rtsp_sound_port"); %>);
addCfg( "sound_sample_rate", "sound_sample_rate", "<% nvram_get("sound_sample_rate"); %>"  );
addCfg("video_port", "video_port", "<% nvram_get("video_port"); %>" );
addCfg("video_frame", "video_frame", "<% nvram_get("video_frame"); %>" );   
addCfg("only_stream_chk", "only_stream", "<% nvram_get("only_stream"); %>" ); 

var cameraList = "<% nvram_get("cameraList"); %>";  
var video_idx_save = "<% nvram_get("video_idx"); %>";

<% runtime_var(); %>

function init(f)
{
	
	var en = <% nvram_get("spook_run"); %>;
	var cmall = new Array();
	var cele = new Array();
	var objSelect = f.video_idx;
	 
	cfg2Form(f);
	
	cmall = cameraList.split("#");
	 
	 for(var n=0;n<cmall.length-1;n++)
	{ 
	 	cele = cmall[n].split(",");
	 	if ( cele[1]==0 )
	  	tmp = " YUV" + " " + cele[2] + "x" + cele[3];
  	else
  		tmp = "MJPG" + " " + cele[2] + "x" + cele[3];
  	var objOption = new Option(tmp,n); 
		objSelect.options[objSelect.options.length] = objOption; 
	}
	
	f.video_idx.options.selectedIndex =  parseInt(video_idx_save,10);
	
	if ( en == 0 )
	{
		f.audio_enable[0].disabled = true;
		f.audio_enable[1].disabled = true;
		f.rtsp_sound_port.disabled = true;
		f.sound_sample_rate.disabled = true;
	}
	else
	{
		f.audio_enable[0].disabled = false;
		f.audio_enable[1].disabled = false;
		EnElements(f);
	}
		
}

function submitF(f) 
{
	form2Cfg(f);
	if ( f.only_stream_chk.checked==true )
		f.only_stream.value = 1;
	else
		f.only_stream.value = 0;
	f.submit_button.value = "media";
	f.action.value = "Apply";
  	f.submit();
}


function EnElements(f)
{
	if ( f.audio_enable[0].checked == true )
	{
		f.rtsp_sound_port.disabled = true;
		f.sound_sample_rate.disabled = true;
	}
	else
	{
		f.rtsp_sound_port.disabled = false;
		f.sound_sample_rate.disabled = false;
	}
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=refresh_ddns value=1>

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY><TR><TD colspan=2 class=titleCell><FONT color=blue><script type="text/javascript">Capture(share.navjsMedia)</script>
	<TR><TD width=150 class=textCell><script type="text/javascript">Capture(share.httpvideoport)</script><TD class=textCell>
	<input name=video_port maxlength=5 size=5> (<script type="text/javascript">Capture(share.videonote+lanIP+":"+videoP)</script>) 

	<TR><TD class=textCell><script type="text/javascript">Capture(share.resolution)</script><TD class=textCell>
	<select name=video_idx size=0>
	<TR><TD class=textCell><script type="text/javascript">Capture(share.videoframe)</script><TD class=textCell>
	<input name=video_frame maxlength=5 size=5> ( 1 - 30 ) 
	<TR><TD class=textCell><script type="text/javascript">Capture(share.onlystream)</script><TD class=textCell>
	<input name=only_stream type=hidden><input name=only_stream_chk type=checkbox> 


	<TR><TD class=textCell>&nbsp;<TD class=textCell>&nbsp;
	<TR><TD class=textCell><script type="text/javascript">Capture(share.audioenable)</script>
	<TD class=textCell>
	<input type=radio name=audio_enable value=0 onclick=EnElements(this.form)> &nbsp;<script type="text/javascript">Capture(share.disable)</script> 
	<input type=radio name=audio_enable value=1 onclick=EnElements(this.form)> &nbsp;<script type="text/javascript">Capture(share.enable)</script> 

	<TR><TD class=textCell><script type="text/javascript">Capture(share.rtspaudioport)</script><TD class=textCell>
	<input name=rtsp_sound_port maxlength=5 size=5> (<script type="text/javascript">Capture(share.audionote+lanIP+":"+audioP)</script>) 
	
	<TR><TD class=textCell><script type="text/javascript">Capture(share.audiosample)</script><TD class=textCell><select name=sound_sample_rate size=0>
	<option VALUE=48000> 48000 
	<option VALUE=44100> 44100
	</select>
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
