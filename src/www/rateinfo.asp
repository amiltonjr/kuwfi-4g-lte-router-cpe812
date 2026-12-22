<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT language=JavaScript>

addCfg("black_manage_enable", "blackmanageenable", <% nvram_get("black_manage_enable"); %>);
addCfg("black_user_action", "blackuser", <% nvram_get("black_user_action"); %>);

<% runtime_var(); %>

function enBlack(f)
{
	if (f.black_manage_enable[0].checked)
	{
		f.black_continue_time.disabled = true;
		f.black_download_threshold.disabled = true;
		f.black_upload_threshold.disabled = true;
		f.autoqos_download_rate.disabled = true;
		f.autoqos_upload_rate.disabled = true;
		f.black_drop_time.disabled = true;
		f.black_list.disabled = true;
		f.black_user.disabled = true;
		
	}
	else
	{
		f.black_continue_time.disabled = false;
		f.black_download_threshold.disabled = false;
		f.black_upload_threshold.disabled = false;
		f.autoqos_download_rate.disabled = false;
		f.autoqos_upload_rate.disabled = false;
		f.black_drop_time.disabled = false;
		f.black_list.disabled = false;
		f.black_user.disabled = false;
		
	}
}

function enQos(f)
{
	if (f.black_user_action[0].checked)
	{
		f.autoqos_download_rate.disabled = true;
		f.autoqos_upload_rate.disabled = true;
		f.black_drop_time.disabled = false;
		f.black_user.disabled = true;
		f.black_list.disabled = false;
	}
	else
	{
		f.black_drop_time.disabled = true;
		f.autoqos_download_rate.disabled = false;
		f.autoqos_upload_rate.disabled = false;
		f.black_user.disabled = false;
		f.black_list.disabled = true;
	}
}

function submitBlack(f)
{
	var mmm =share.messinvanum;
	var n = 0;
	
	if (f.black_manage_enable[1].checked)
	{
		if (!validNumCheck(f.black_continue_time, mmm))
			return;
		if (!validNumCheck(f.black_download_threshold, mmm))
			return;
		if (!validNumCheck(f.black_upload_threshold, mmm))
			return;
		if (!validNumCheck(f.autoqos_download_rate, mmm))
			return;
		if (!validNumCheck(f.autoqos_upload_rate, mmm))
			return;
			
		if (!validNumCheck(f.black_drop_time, mmm))
			return;
	}
		
	n = Number(f.black_continue_time.value);
	if ( n > 999)
	{
		alert(share.rateinfoalermintoola);
		return;
	}
	n = Number(f.black_download_threshold.value);
	if ( n > 999)
	{
		alert(share.rateinfoalerdowntoola);
		return;
	}
	n = Number(f.black_upload_threshold.value);
	if ( n > 999)
	{
		alert(share.rateinfoaleruploadtoola);
		return;
	}
	n = Number(f.autoqos_download_rate.value);
	if ( n > 999)
	{
		alert(share.rateinfoalerdowntoola);
		return;
	}
	n = Number(f.autoqos_upload_rate.value);
	if ( n > 999)
	{
		alert(share.rateinfoaleruploadtoola);
		return;
	}
	n = Number(f.black_drop_time.value);
	if ( n > 999)
	{
		alert(share.rateinfoalerforbacceinternettoola);
		return;
	}
	
	f.submit_button.value = "rateinfo";

	f.action.value = "Apply";

  f.submit();
}

function CancelThisForm(f)
{
	location="rateinfo.asp";
}
function init(f)
{
	var en = <% nvram_get("black_manage_enable"); %>;
	var nn = <% nvram_get("black_user_action"); %>;
	
	cfg2Form(f);
	if (en == 1)
	{
		f.black_continue_time.disabled = false;
		f.black_download_threshold.disabled = false;
		f.black_upload_threshold.disabled = false;
		f.black_drop_time.disabled = false;
		
	}
	else
	{
		f.black_continue_time.disabled = true;
		f.black_download_threshold.disabled = true;
		f.black_upload_threshold.disabled = true;
		f.black_drop_time.disabled = true;
		
	}
	
	if (nn == 1)
	{
		f.black_drop_time.disabled = true;
		f.autoqos_download_rate.disabled = false;
		f.autoqos_upload_rate.disabled = false;
		f.black_user.disabled = false;
		f.black_list.disabled = true;
	}
	else
	{
		f.autoqos_download_rate.disabled = true;
		f.autoqos_upload_rate.disabled = true;
		f.black_drop_time.disabled = false;
		f.black_user.disabled = true;
		f.black_list.disabled = false;
	}
	
menuFix();
if(sele_3g=="5")
show_sig_pic("pic",signalstrength);
}

function PopupBlack()
{
	window.open('black_table.asp',share.rateinfoblacklist,
            'width=800,height=480,toolbar=no,status=no,scrollbars=yes,resizable=yes,menubar=no');
}

function PopupUser()
{
	window.open('autoqos_table.asp',share.rateinfoqoslist,
            'width=800,height=480,toolbar=no,status=no,scrollbars=yes,resizable=yes,menubar=no');
}

function getFront(mainStr,searchStr){
    foundOffset=mainStr.indexOf(searchStr);
    if(foundOffset==-1){
       return null;
    }
    return mainStr.substring(0,foundOffset);
}

function getEnd(mainStr,searchStr){
    foundOffset=mainStr.indexOf(searchStr);
    if(foundOffset==-1){
       return null;
    }
    return mainStr.substring(foundOffset+searchStr.length,mainStr.length);
}

function replaceString(mainStr,searchStr,replaceStr){
    var front=getFront(mainStr,searchStr);
    var end=getEnd(mainStr,searchStr);
    if(front!=null && end!=null){
       return front+replaceStr+end;
    }
    return null;
}

function divmess1()
{
	var replaceStr1="<input size=3 maxlength=3 type=text name=black_continue_time value=\"<% nvram_get("black_continue_time"); %>\">";
	var replaceStr2="<input size=3 maxlength=3 type=text name=black_download_threshold value=\"<% nvram_get("black_download_threshold"); %>\">";
	var replaceStr3="<input size=3 maxlength=3 type=text name=black_upload_threshold value=\"<% nvram_get("black_upload_threshold"); %>\">";	
	var m=replaceString(share.rateinfomess1,"10",replaceStr1);
	 m=replaceString(m,"40",replaceStr2);
	 m=replaceString(m,"12",replaceStr3);
	document.write(m);	
}

function divmess2()
{
	var replaceStr="<input size=3 maxlength=3 type=text name=black_drop_time value=\"<% nvram_get("black_drop_time"); %>\">";	
	var m=replaceString(share.rateinfomess2,"5",replaceStr);
	document.write(m);	
}

function divmess3()
{
	var replaceStr1="<input type=text maxlength=3 size=3 name=autoqos_download_rate value=\"<% nvram_get("autoqos_download_rate"); %>\">";
	var replaceStr2="<input type=text maxlengt=3 size=3 name=autoqos_upload_rate value=\"<% nvram_get("autoqos_upload_rate"); %>\">";
	var m=replaceString(share.rateinfomess3,"1",replaceStr1);
	m=replaceString(m,"5",replaceStr2);
	document.write(m);	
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

<TABLE align=center width=100%>
<TR>
	<TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.rateinfoblacklistmana)</script></b>

<TR>
	<TD class=textCell width=20>
    <TD class=textCell> <input type=radio name=black_manage_enable value=0 onclick=enBlack(this.form)>&nbsp;&nbsp;<script type="text/javascript">Capture(share.disable)</script>
<TR>
	<TD class=textCell width=20>
    <TD class=textCell> <input type=radio name=black_manage_enable value=1 onclick=enBlack(this.form)>&nbsp;&nbsp;<script type="text/javascript">Capture(share.enable)</script>
<TR>
	<TD class=textCell width=20>
    <TD class=textCell colspan=2>&nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">divmess1()</script>:
<TR>
	<TD class=textCell width=20>
    <TD class=textCell>&nbsp;&nbsp;&nbsp;&nbsp;
	<input type=radio name=black_user_action value=0 onclick=enQos(this.form)> <script type="text/javascript">divmess2()</script>
	<TD class=textCell width=100><input type=button class=mainbutton name=black_list id="blacklist1" onclick=PopupBlack()><script type="text/javascript">document.getElementById("blacklist1").value=share.rateinfoblacklist</script>
<TR>
	<TD class=textCell width=20>
    <TD class=textCell>&nbsp;&nbsp;&nbsp;&nbsp;
	<input type=radio name=black_user_action value=1 onclick=enQos(this.form)> <script type="text/javascript">divmess3()</script>
	<TD class=textCell width=100><input type=button class=mainbutton name=black_user id="userlist1" onclick=PopupUser()><script type="text/javascript">document.getElementById("userlist1").value=share.rateinfouserlist</script>
<TR>
	<TD class=textCell width=20>
    <TD class=textCell align=right><p>&nbsp;</p>
      <p>
	<input type=button class=mainbutton name="submitBlk" id="apply1" onclick=submitBlack(this.form)>
      </p>
    <TD class=textCell align=left>
	  <p>&nbsp;	</p>
	  <p>
	<input type=button class=mainbutton name="cancel_blk" id="cancel" onclick=CancelThisForm(this.form)>
    <script type="text/javascript">document.getElementById("apply1").value=share.sbuttonapply;document.getElementById("cancel").value=share.sbuttoncancle</script>
      </p>
<TR>
	<TD colSpan=3 height=10>&nbsp;<hr>
	
<TR>
	<TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.rateinfostalist)</script></b>

<IFRAME name=frame12 align=middle marginWidth=1 
                  marginHeight=1 src="ratetable.asp" frameBorder=0 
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
