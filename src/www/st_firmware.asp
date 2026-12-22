<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT language=JavaScript src=js/updatevar.js></SCRIPT>
<SCRIPT language=JavaScript src=js/diag.js></SCRIPT>
<SCRIPT language=JavaScript src=js/onlineupdate.js></SCRIPT>
<SCRIPT>
FirwareVerion="<% nvram_get("software_version"); %>";
FirwareDate="build: " + "<% aspGetInfo("Version",5); %>" + " @ " + "<% aspGetInfo("Version",3); %>"+ " <% aspGetInfo("Version",4); %>";

<% runtime_var(); %>

var barLength;

// 1000*50/300  = 167
function chk_upgrade()
{
  bar_width = document.getElementById("bg").clientWidth;
  barLength = bar_width;
  TITLE.innerHTML='<font color=blue>'+share.firmwareuploadfilemess1+'...';
  setTimeout('start();',200);
}
 
function start()
{
  if( barLength-- > 0 )
  {
   if ( barLength == 275 )
   	TITLE.innerHTML="<font color=red>"+share.firmwareupgrademess1+"...";
   ps.style.width = barLength;
   bn.innerHTML = Math.floor((bar_width-barLength)/bar_width*100)+"%";
   setTimeout('start();',200);
  }
}



function init(f)
{
	f.reset();
	flag=0;
}

function submitF(f)
{
	var hid = document.frmSetup;
	
	if(hid.files.value.length == 0)
	{
			alert(share.alerselectonefile);
	}
	else
	{
		if (confirm(share.firmwarealerupgrademess1))
		{
			alert(share.firmwarealerupgradenottakeoffpower);
			Main.style.visibility ="hidden";
			Result.style.visibility ="visible";
			hid.ok_submit.disabled = true;
			hid.submit();
			chk_upgrade();
			
		}
	}
}




function DisplayHead() {
    RenderHeadShell("<form name='frmSetup' method='post' action='upgrade.cgi' enctype='multipart/form-data'>");
}

function checkversion()
{
	checkversionWindow(share.note, share.firmwarecheckwait);
	
}


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<input type=hidden name=upgradetype value="router">
<div id=Main style=position:relative;visibility:visible;>
<TABLE width=100% border=0 cellPadding=3 cellSpacing=0><TBODY><TR><TD class=titleCell><B><script type="text/javascript">Capture(share.firmwareupgradesoft)</script></B>
<TR><TD bgcolor=white>
<TABLE cellPadding=5 border=0>
<TR><TD class=textCell><script type="text/javascript">
Capture(share.firmwaregetsoftwaremess1);
var m = '<INPUT class=bigbutton type=button value="'+share.checkonlinefirmware+'" onclick=checkversion()>';
Capture(m);
</script>
<BR><BR><script type="text/javascript">Capture(share.firmwarebuiltinsoftwareversion)</script>: <% nvram_get("router_name"); %> &nbsp;<SCRIPT language=JavaScript>
                document.write( FirwareVerion );
           </SCRIPT> <br><script type="text/javascript">Capture(share.firmwarebuiltinsoftwaredate)</script>:&nbsp; <% compile_date(); %> <% compile_time(); %>
                
           <BR><BR><script type="text/javascript">Capture(share.attention)</script>:&nbsp;<script type="text/javascript">Capture(share.firmwareduringupgrademess1)</script>.<BR><BR>
   <TR><TD align=center valign=middle bgcolor=white><INPUT type=file size=65 name=files><TR><TD class=noteCell>
<HR><b><script type="text/javascript">Capture(share.attention)</script>:</b> <script type="text/javascript">Capture(share.firmwareseebrowsemess1)</script>.</TABLE></TABLE>
		
<div id=Result align=center style="position:absolute;visibility:hidden; z-index:-1; left: 0px; top: 0px">
	<TABLE class =top width=600 cellspacing=0 cellpadding=1 border=0><TR><TD class=titleCell><B><script type="text/javascript">Capture(share.firmwareupgradesoft)</script></B>
	<TR><TD bgcolor=white align=center>&nbsp;
	<TR><TD bgcolor=white align=center>&nbsp;
	<TR><TD bgcolor=white align=center>&nbsp;
	<TR><TD bgcolor=white align=center>
	<TABLE cellspacing=0 cellpadding=1  border=0>
		<TR><TD class=textCell align=center colspan=2>&nbsp;</td></tr>
		<TR><TD class=textCell align=center colspan=2><div id=TITLE></div></td></tr>
		<TR><TD class=textCell align=center colspan=2>&nbsp;</td></tr>
		<TR><TD class=textCell><div id="bg"><div id="ps"></div></div></td><td width=50 align=left><div id="bn"></div></td></tr>
		<TR><TD class=textCell align=center colspan=2>&nbsp;</td></tr>
		<TR><TD class=textCell align=center colspan=2>&nbsp;</td></tr>
	</TABLE>
</TABLE>		
</div>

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
