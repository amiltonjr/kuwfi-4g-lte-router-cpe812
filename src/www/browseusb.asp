<html>
<head>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<script>

var curdir="<% cur_show_dir(); %>";
var rootdir="<% cur_root_dir(); %>";

//var filesList= "codepages;1;4896;2008-10-11 19:23&test;1;12345409600000;2008-11-11 19:23&1234567890.txt;0;123496;2008-09-11 19:23&test1234567890;0;1254096;2008-11-12 19:23";
var startIndex = -1;
var filesList = "<% new_file_list(); %>";
var filesArr = filesList.split('/');
var smethod;
var extfile = Array (
"aac"   ,"cat"  ,"dxf"    ,"inf"  ,"mpeg"  ,"rar"      ,"wav",
"ace"   ,"cdr"  ,"emf"    ,"ini"	,"mpg"   ,"rm"       ,"wma",
"ai"	  ,"chm"  ,"eps"    ,"iso"	,"msi"   ,"rmvb"     ,"wmd",
"ain"   ,"com"  ,"et"     ,"jpeg"	,"nrg"   ,"rtf"      ,"wmf",
"amr"   ,"css"  ,"ett"    ,"jpg"	,"ocx"   ,"swf"      ,"wm" ,
"app"   ,"cur"  ,"exe"    ,"js"	  ,"ogg"   ,"tar"      ,"wmv",
"arj"   ,"dat"  ,"files"  ,"m3u"	,"ogm"   ,"tiff"     ,"wps",
"asf"   ,"db"   ,"fla"    ,"max"	,"pdf"   ,"tif"      ,"wpt",
"asp"   ,"dir"  ,"ftp"    ,"mdb"	,"png"   ,"txt"      ,"xls",
"aspx"  ,"dll"  ,"gif"    ,"mde"	,"pot"   ,"unknown"  ,"xlt",
"av"	  ,"dmv"  ,"hlp"    ,"mht"	,"ppt"   ,"url"      ,"xml",
"avi"   ,"doc"  ,"htm"    ,"mid"	,"psd"   ,"vbs"      ,"zip",
"bin"   ,"dot"  ,"html"   ,"midi"	,"pub"   ,"vsd"      ,"bmp",
"dps"   ,"icl"  ,"mov"	  ,"qt"	  ,"vss"   ,"cab"      ,"dpt",
"ico"   ,"mp3"	,"ra"	    ,"vst"  ,"cad"   ,"dwg"      ,"img",
"mp4"	  ,"ram"  ,"wave");


<% runtime_var(); %>

var origip = "<% nvram_get("lan_ipaddr"); %>"
var netip=origip.replace(/\d{1,3}$/,"");


function ChangeDir(dirstr)
{
	var f = document.frmSetup;
	
	startIndex = -1;
	f.submit_button.value = "browseusb";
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
	
	f.submit_button.value = "browseusb";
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
	if (filesArr[0] == '' || (filesArr.length==1 && filesArr[0].indexOf("space.disk")==0) )
		document.write( share.nostoragefound );
	else	
		document.write(share.usbfilestabcurrentfile+":"+curdir);
}

function formatFloat(src, pos)
{
    return Math.round(src*Math.pow(10, pos))/Math.pow(10, pos);
}

function play( url )
{
	if(window.playWin && !window.playWin.closed)
	{
		 window.playWin.close();
	}
	
	document.frmSetup.playFile.value = url;
	playWin = window.open('play.asp',"",
            'toolbar=no,status=no,scrollbars=yes,resizable=no,menubar=no');	
}

function getBrowserUrl( fullpath )
{
	var	index3 = fullpath.lastIndexOf('.');
	var lower_lastname = fullpath.substring(index3+1);	
	var	rt;
	
	lower_lastname = lower_lastname.toLowerCase();
	
	rt = "<A href=http://" + origip + ":8100"+ encodeURI(fullpath.substr(8)) + " target=\"_blank\">";
	
	return rt;
}
function ShowTable()
{
	var st,img, nn, as,ae, chkstr, m;
	var ext, extname,tmp,i;
	
	if (filesArr[0] == '' || (filesArr.length==1 && filesArr[0].indexOf("space.disk")==0) )
	{
		return;
	}

	m = "<table align=center width=90% border=0>";
	m += "<tr class=titletd><td width=180>"+share.usbfilestabname+"<td width=100 align=right>"+share.usbfilestabsize+"<td width=90 align=right>"+share.usbfilestabtype+"<td width=140 align=right>"+share.usbfilestabchangedate+"</tr>";

	for(var i=0; i<(filesArr.length); i++)
	{
		var elem = filesArr[i].split(';');

		if ( elem[0]=="space.disk" ) continue;

		if ( elem[2] >= 1024*1024*1024 ) elem[2] = formatFloat(elem[2]/(1024*1024*1024),2) + ' GB';
		else if ( elem[2] >= 1024*1024 ) elem[2] = formatFloat(elem[2]/(1024*1024),2) + ' MB';
	  	else  elem[2] = formatFloat(elem[2]/(1024),2) + ' KB';
	        
		if ( elem[1] == "1" )
		{
			img = "<img src=images/ftype/dir.gif border=0>";
			st = share.usbfilestabfiles;
			elem[2] = "";
		}
		else
		{
			extname="";
			tmp = elem[0];
			
			ext = tmp.lastIndexOf(".");
			if ( ext != -1 )
				extname = (tmp.substring(ext+1)).toLowerCase();
			
			img = "<img src=images/ftype/unknown.gif border=0>";
			if ( extname != "" )
			{	
				for(j=0; j<extfile.length; j++ )
				{
					if ( extname == extfile[j] ) 
					{
						img = "<img src=images/ftype/" + extname + ".gif border=0>"; 
						break;
					}
				} 
				
			} 
			
			st = share.usbfilestabfile;
		}		 
	   
	  	odir = curdir + elem[0];
		dir = ""; 
		for(j=0; j<odir.length;j++ )
		{
			if ( odir.charAt(j)==' ' ) {dir+='%20';}//"\\\\";}
			else dir += odir.charAt(j);
		}
			     
	  	if ( elem[1]=="1" )
		{
			as = '<A href=javascript:ChangeDir(\"' + dir + '\")><font class=mainmenuNormal>';
		}
		else if ( elem[1]=="0" )
		{
			as = getBrowserUrl( curdir + elem[0] );
			as += '<font class=mainmenuNormal>';
		}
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
		
		s = "<tr><td align=left>"+as+img+nn+ae+"<td align=right>"+elem[2]+"<td align=right>"+st+"<td align=right>"+elem[3] + "</tr>";	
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

}


function init(f)
{
	var open_rootdir;
	
		
	open_rootdir = "/var/mnt";
	
	smethod = "all";
	
	

/*	if ( open_rootdir != rootdir )
	{
		RootDir(open_rootdir);
	} */
	
	ShowTable();

}

</script>
  </head>

<body onload=init(document.frmSetup) onbeforeunload=mybeforeunload()>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>

<form name=frmSetup method=get action=apply.cgi>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=inport_filesList>
<input type=hidden name=playFile>
<input type=hidden name=action value="Apply">		
<table align=center width=90%>
<tr><td align=left style='word-wrap:break-word;word-break:break-all'><script>ShowCurDir();</script></td></tr>
</table>
<div id=List></div>
</form>
<script>
DisplayHelp();
DisplayTail();
</script> 
</body>
</html>
