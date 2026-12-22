<html>
<head>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<LINK href=globe.css type=text/css rel=stylesheet>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<script>
var origip = "<% nvram_get("lan_ipaddr"); %>"
var netip=origip.replace(/\d{1,3}$/,"");
var curdir="<% cur_show_dir(); %>";
var rootdir="<% cur_root_dir(); %>";

//var filesList= "codepages;1;4896;2008-10-11 19:23&test;1;12345409600000;2008-11-11 19:23&1234567890.txt;0;123496;2008-09-11 19:23&test1234567890;0;1254096;2008-11-12 19:23";
var startIndex = -1;
var filesList = "<% new_file_list(); %>";
var filesArr = filesList.split('/');
var smethod;

function ChangeDir(dirstr)
{
	var f = document.frmSetup;
	
	startIndex = -1;
	f.submit_button.value = "usbfiles_table";
	a = dirstr.substring(dirstr.length-1,dirstr.length);
	if ( a != "/" )  dirstr += "/";
	dir ="";
	for(j=0; j<dirstr.length;j++ )
	{
		if ( dirstr.charAt(j)=="\\" ) dir+=" ";
		else dir += dirstr.charAt(j);
	}

	f.action.value = "SearchDir"+dir;
	f.submit();
}

function RootDir(dirstr)
{
	var f = document.frmSetup;
	
	f.submit_button.value = "usbfiles_table";
	a = dirstr.substring(dirstr.length-1,dirstr.length);
	if ( a != "/" )  dirstr += "/";
	dir ="";
	for(j=0; j<dirstr.length;j++ )
	{
		if ( dirstr.charAt(j)=="\\" ) dir+=" ";
		else dir += dirstr.charAt(j);
	}
	
	f.action.value = "RootDir"+dir;
	f.submit();
}

function CloseThisWindow()
{
	window.close();
}

function mybeforeunload()  { ChangeDir(rootdir); }

function refresh_dir()
{
	ChangeDir(curdir);
}

function ShowCurDir()
{
	document.write(share.usbfilestabcurrentfile+":"+curdir);
}

function formatFloat(src, pos)
{
    return Math.round(src*Math.pow(10, pos))/Math.pow(10, pos);
}

function ShowTable()
{
	var st,img, nn, as,ae, chkstr, m;
	
	if (filesArr[0] == '')
		return;

	m = "<table align=center width=90% border=0>";
	m += "<tr class=titletd><td width=180>"+share.usbfilestabname+"<td width=100>"+share.usbfilestabsize+"<td width=90>"+share.usbfilestabtype+"<td width=140>"+share.usbfilestabchangedate+"<td align=center>"+share.usbfilestabchoose+"</tr>";

	for(var i=0; i<(filesArr.length); i++)
	{
		var elem = filesArr[i].split(';');
		if ( elem[2] >= 1024*1024*1024 ) elem[2] = formatFloat(elem[2]/(1024*1024*1024),2) + ' GB';
		else if ( elem[2] >= 1024*1024 ) elem[2] = formatFloat(elem[2]/(1024*1024),2) + ' MB';
	        else  elem[2] = formatFloat(elem[2]/(1024),2) + ' KB';
	        
		if ( elem[1] == "1" )
		{
			img = "<img src=images/dir.jpg border=0>";
			st = share.usbfilestabfiles;
			elem[2] = "";
		}
		else
		{
			img = "<img src=images/files.jpg border=0>";
			st = share.usbfilestabfile;
		}		 
	        
	        if ( elem[1]=="1" )
		{
			odir = curdir + elem[0];
			dir = ""; 
			for(j=0; j<odir.length;j++ )
			{
				if ( odir.charAt(j)==' ' ) {dir+="\\\\";}
				else dir += odir.charAt(j);
			}
			
			as = '<A href=javascript:ChangeDir(\"' + dir + '\")><font class=mainmenuNormal>';
		}
		//else if ( elem[1]=="0" )
		//	as = "<A href=javascript:HttpDownload(\"" + curdir + elem[0]+ "\")><font class=mainmenuNormal>";
		//	as = "<A href=" + curdir + elem[0]+ "><font class=mainmenuNormal>";
	        else as=""; 

		nn="";
	        
		for(j=0; j<elem[0].length;j++ )
		{
			nn += elem[0].charAt(j);
			if ( j == 18 )
			{
				nn += '...';
				break;
			}
		}
		
		if ( elem[1]=="1" )
		{
			ae = "</font></A>";
		}
		else ae ="";
		
		if ( nn == '..' && elem[1]=='1')
			chkstr = "";
		else if ( elem[1]=='1' && smethod=="dir" )
			chkstr = "<input type=checkbox name=check"+i+" onclick=SelectPath("+i+")>";
		else if ( elem[1]=='0' && smethod=="file" )
			chkstr = "<input type=checkbox name=check"+i+" onclick=SelectPath("+i+")>";
		else if (  smethod=="all" )
			chkstr = "<input type=checkbox name=check"+i+" onclick=SelectPath("+i+")>";
		else
			chkstr = "";
		
		s = "<tr><td align=left>"+as+img+nn+ae+"<td align=right>"+elem[2]+"<td>"+st+"<td>"+elem[3]+"<td align=center>" + chkstr + "</tr>";	
		m += s;	
		
		
	}

	m += "</table>";
	document.getElementById("List").innerHTML = m;
}

function SelectPath(idx)
{
	if ( startIndex !=-1 )
		eval("document.frmSetup.check"+startIndex+".checked = false");
	eval("document.frmSetup.check"+idx+".checked = true");
	startIndex = idx;
}


function SubmitTable()
{
	if ( startIndex != -1 )
	{
		var elem = filesArr[startIndex].split(';');
	}	
	if(typeof(opener.document.frmSetup.samba_path) != 'undefined')
		opener.document.frmSetup.samba_path.value = curdir + elem[0];
	window.close();
}


function init(f)
{
	var open_rootdir;
	
		
	if(typeof(opener.document.frmSetup.browsedir) != 'undefined')
		open_rootdir = opener.document.frmSetup.browsedir.value;
	else
		open_rootdir = "/mnt/";
	
	if(typeof(opener.document.frmSetup.selectmethod) != 'undefined')
		smethod = opener.document.frmSetup.selectmethod.value;
	else
		smethod = "dir";
	

	if ( open_rootdir != rootdir )
	{
		RootDir(open_rootdir);
	}
	
	ShowTable();

}

</script>
  </head>

<body onload=init(document.frmSetup) onbeforeunload=mybeforeunload()>
<form name=frmSetup method=post action=apply.cgi>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=inport_filesList>
<input type=hidden name=action value="Apply">		
<table align=center width=90%>

<tr align=right><td><INPUT class=actButton type=button id="refresh1" onclick=refresh_dir()>&nbsp;<INPUT class=actButton type=button id="close1" onclick=CloseThisWindow()>&nbsp;<input class=actButton type=button onclick=SubmitTable() id="apply1"><script type="text/javascript">document.getElementById("refresh1").value=share.sbuttonrefres;document.getElementById("close1").value=share.sbuttonclos;document.getElementById("apply1").value=share.sbuttonapply</script>
<tr><td align=left style='word-wrap:break-word;word-break:break-all'><script>ShowCurDir();</script></td></tr>
</table>

<div id=List></div>


</form>

</body>
</html>
