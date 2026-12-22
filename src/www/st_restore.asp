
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

function SaveDefault()
{
	var f = document.saveDefaultFrm;
	
	if (confirm(share.strestoresavedefaultconfirm))
	{
		//f.submit_button.value = "st_restore";
		//f.action.value = "saveasdefault";
  		f.submit();  
	}	
}

function Backup()
{
	
	document.location.href = "R3G.cfg";
	
}
function restoreBackup()
{
	var hid = document.frmSetup;
	if(hid.files.value.length == 0)
	{
		alert(share.alerselectonefile);
	}
	else
	{
    if (confirm(share.strestoreconfirrestorefromfilemess1))
		{
			/*
			hid.encoding="multipart/form-data" ;
			hid.action="restore.cgi" */
			hid.submit();
			alert(share.strestorealerrestorenottakeoffpower);
			return true;
		}
		return false;
	}
}
function makeSure()
{
	if (confirm(share.strestoreconfirrestoremess1))
	{
		//document.frmSetup.action="Restore";
		document.frmSetup.submit_button.value = "index";
		
		document.frmSetup.submit();
	}
}


function DisplayHead() {
    RenderHeadShell("");
}

</SCRIPT></head><body >
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>


<TABLE cellSpacing=0 cellPadding=3 border=0 width=100%><TBODY>
<FORM name='saveDefaultFrm' method=post action=apply.cgi>
<input type=hidden name=submit_button value="st_restore">
<input type=hidden name=action value="saveasdefault">

<TR><TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.strestoresavedefault)</script></B>
<TR><TD class=textCell valign=top>&nbsp;<TD class=textCell><script type="text/javascript">Capture(share.strestorepushsavebuttonmess2)</script>.
<BR><BR><TD width=100 align=right><INPUT class=mainbutton type=button id="backup2" onclick=javascript:SaveDefault()><script type="text/javascript">document.getElementById("backup2").value=share.sbuttonsave+"..."</script>
</form>
<TR><TD colspan=4>&nbsp;</TD>

<TR><TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.strestoresavesetting)</script></B>
<TR><TD class=textCell valign=top>&nbsp;<TD class=textCell><script type="text/javascript">Capture(share.strestorepushsavebuttonmess1)</script>.
<BR><BR><TD width=100 align=right><INPUT class=mainbutton type=button id="backup1" onclick=javascript:Backup()><script type="text/javascript">document.getElementById("backup1").value=share.sbuttonbackup+"..."</script></TABLE>
<hr>
<TABLE cellSpacing=0 cellPadding=3 border=0 width=100%>
<FORM name='frmSetup' method=post action=restore.cgi encType=multipart/form-data>
<input type=hidden name=submit_button >
<TBODY><TR><TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.strestoreloadsetting)</script></b>
	<TR><TD class=textCell>&nbsp;<TD class=textCell> <script type="text/javascript">Capture(share.strestorebushloadbuttonmess1)</script>.<BR>
<BR><TD width=100 rowspan=2 align=right><INPUT class=mainbutton type=button id="huifu" onclick=javascript:restoreBackup()><script type="text/javascript">document.getElementById("huifu").value=share.sbuttonrecover</script>
<TR><TD class=textCell>&nbsp;<TD class=textCellC><input type=file name=files size=25>
<TR><TD class=textCell>&nbsp;<TD colspan=2 class=textCell><HR><b><script type="text/javascript">Capture(share.attention)</script>:</b> <script type="text/javascript">Capture(share.strestorebrowswemess1)</script>.</TABLE>	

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
