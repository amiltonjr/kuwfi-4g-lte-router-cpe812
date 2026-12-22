<HTML>
<HEAD>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>
<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT>

addCfg("samba_enable_check", "sambaEn", <% nvram_get("samba_enable"); %> );

<% runtime_var(); %>


<% samba_user_list(""); %>

var edit_enable = 0;
var edit_array = 0;
var max=30;

function addSambaPath()
{
	var f = document.frmSetup;
	
	if(window.UsbFileWin && !window.UsbFileWin.closed)
	{
		 window.UsbFileWin.close();
	}
		
	UsbFileWin = window.open('usbfiles_table.asp','',
            'width=680,height=400,toolbar=no,status=no,scrollbars=yes,resizable=no,menubar=no');

}

function adjustApp()
{
	var k=0;
	
	
	for(var i=1; i<=max; i++ )
	{
	
		var uf=getCfg("sambaList"+i);
		var t=uf.split(";");
		
		if (t.length>=6)
		{
			if ( t[2]=='' || t[3]=='' || t[4]=='' || t[5]=='' || t[6]=='' || t[7]=='' ) 
			{
				for(j=i; j<max; j++ )
				{
					m=getCfg("sambaList"+(j+1));
					setCfg("sambaList"+j, m ); 
				}
				setCfg("sambaList"+max, "" ); 				
			}
		}
		else
		{
			for(j=i; j<max; j++ )
			{
				m=getCfg("sambaList"+(j+1));
				setCfg("sambaList"+j, m ); 
			}
			setCfg("sambaList"+max, "" ); 
		}
		
	}
}
function submitF(f)
{ 
	var url,s;

	f.samba_user_list.value = "";
	
	if ( f.samba_enable_check.checked == true )
		f.samba_enable.value = "1";
	else
		f.samba_enable.value = "0";

	for (var i = 1; i <= max; i++)
  	{
  		var uf = getCfg("sambaList"+i);
  		if (uf == "")
  			continue;
  		if (f.samba_user_list.value != "")
  			f.samba_user_list.value += "#";
  		f.samba_user_list.value += uf;
  	}  	
  
	f.submit_button.value = "samba";
	
	f.action.value = "Apply";

  	f.submit();
}



function addSambaApp()
{ 
	var f = document.frmSetup;
	
	var url,s, pass, policy;

	if (f.samba_username.value == "" )
	{
		alert(share.sambaalerusernamenull);
		return;
	}
	
	if (f.samba_password.value == "" )
	{
		alert(share.sambaaleruserpasswdnull);
		return;
	}
	
	if (f.samba_password.value != f.samba_password2.value)
	{
		alert(share.alerconfirmpasswdwrong);
		return;
	}
	
	if ( f.fun.checked==true ) s = 1;
	else s = 0;
	
	policy ="1;1;1";
	
	
	if ( f.samba_path.value == "" )
	{
		alert(share.sambaalerselectopdirectory);
		return;
	}
	
	url = s + ";" + f.samba_username.value + ";" + f.samba_password.value + ";" + f.samba_path.value + ";" + policy;

	if (edit_enable == 1)
  	{
  		setCfg("sambaList"+edit_array,url);
  		var tmpname = "sambaList" + edit_array;
  		addCfg(tmpname, "tmp client name", url);
  	}
  	else
  	{
  		for (var i = 1; i <= max; i++)
  		{
  			var uf = getCfg("sambaList"+i);
  			if (uf == "")
  			{
  				setCfg("sambaList"+i,url);
  				var tmpname = "sambaList" + i;
  				addCfg(tmpname, "tmp client name", url);
  				break;
  			}
  		}
  	}  	
  
  	reset_value();
  	showList();
  	f.addEntry.value=share.addtolist;
  	edit_enable = 0;
  	edit_array = 0;
}

function reset_value()
{
	var f = document.frmSetup;
	f.samba_username.value = "";
	f.samba_password.value = "";
	f.samba_password2.value = "";
	f.samba_path.value = "";
	//f.readable.checked = false;
	//f.writeable.checked = false;
	//f.browseable.checked = false;
	f.fun.checked = false;
}


function init(f)
{
	cfg2Form(f);
	showList();
}

function DisplayHead() {
    RenderHeadShell("<form name='frmSetup' method='post' action='apply.cgi'>");
}


</SCRIPT></head><body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("usb_sel3g"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<input type=hidden name=samba_user_list value="">
<input type=hidden name=samba_enable value="">
<input type=hidden name=browsedir value="/var/mnt/">
<input type=hidden name=selectmethod value="dir">
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD class=titleCell colspan=2><B><script type="text/javascript">Capture(share.sambafileshare)</script></B>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sambashareenable)</script>:<TD><INPUT name=samba_enable_check type=checkbox>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sambausername)</script>:<TD><input name=samba_username  size=20 maxlength=16>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sambapassword)</script>:<TD><input name=samba_password type=password size=21 maxlength=16>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sambaconfirmpasswd)</script>:<TD><input name=samba_password2 type=password size=21 maxlength=16>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sambaoperlist)</script>:<TD><input name=samba_path size=20 maxlength=255>&nbsp;&nbsp;
<script>document.write("<input type=button class=mainbutton name=addPath value="+ share.sambareadu + "... onclick=addSambaPath()>" ); </script>
<TR class=textCell><TD><script type="text/javascript">Capture(share.enable)</script>:<TD><INPUT name=fun type=checkbox>
<tr><td><td><script>document.write("<input type=button class=mainbutton name=addEntry value="+ share.addtolist +" onclick=addSambaApp()>");</script>
</TABLE>

<div id=List></div>


</td>
</tr>
<SCRIPT>
	
function EditSpeApp(i)
{
	var f = document.frmSetup;
	
	var s = getCfg("sambaList"+i);
	if(s.length > 0)
	{
		var usernamestr =decomList(s,7,1,";");
		var passwdstr=decomList(s,7,2,";");
   		var pathstr=decomList(s,7,3,";");
   		//var read = parseInt(decomList(s,7,4,";"),10) ;
   		//var write = parseInt(decomList(s,7,5,";"),10) ;
   		//var browse = parseInt(decomList(s,7,6,";"),10) ;
   		var chk=parseInt(decomList(s,7,0,";"),10) ;      
	
			
		f.samba_username.value = usernamestr;
		f.samba_password.value = passwdstr;
		f.samba_password2.value = passwdstr;	
		
		f.samba_path.value = pathstr;
		
		if (chk)
			f.fun.checked = true;
		else
			f.fun.checked = false;
		
		/*if ( read )
			f.readable.checked = true;
		else
			f.readable.checked = false;	
			
		if ( write )
			f.writeable.checked = true;
		else
			f.writeable.checked = false;
		
		if ( browse )
			f.browseable.checked = true;
		else
			f.browseable.checked = false; */
			     
       		edit_enable = 1;
       		edit_array = i;
	}
}

function ChangeTable(a)
{
	f = document.frmSetup;
	t = document.getElementById("speapp_t");
	EditSpeApp(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	f.delSelButton.disabled = false;
}
function delSelected(a)
{
	var f = document.frmSetup;
	t = document.getElementById("speapp_t");
	for(var i=0; i < t.length; i++)
	{
		if(t.options[i].selected == true)
		{
			var iii = i + 1;
			setCfg("sambaList"+iii,"");
			var tmpcname = "sambaList"+iii;
			addCfg(tmpcname, "delslec", "");
		}
	}
	f.addEntry.value=share.addtolist;
	reset_value();
	adjustApp();
	//f.delSelButton.disabled = true;
	document.getElementById("delSelButton").disabled = true;
	showList();
}
function delAll(a)
{
	f = document.frmSetup;
	t = document.getElementById("speapp_t");
	for (var i = 1; i <= max; i++)
	{
		setCfg("sambaList"+i,"");
		var tmpcname = "sambaList"+i;
		addCfg(tmpcname, "delslec", "");
	}
	adjustApp();
	f.addEntry.value=share.addtolist;
	showList();
	reset_value();
}
function AddNewEntry()
{
	f = document.frmSetup;
	edit_enable = 0;
	edit_array = 0;

	addSambaApp();
	showList();
	reset_value();
	document.getElementById("btnNew").style.visibility ="hidden";
	f.addEntry.value=share.addtolist;
	//f.delSelButton.disabled = true;
	document.getElementById("delSelButton").disabled = true;
}

function showList()
{
	var m = '';
	 m = '<table width=303 border="0" cellpadding="2" cellspacing="2">';

	m += '<tr><td align=right><select multiple name=speapp_t id=speapp_t size=9 onchange=ChangeTable(this) style=\"width:90%;\">';



	for(var i=1; i<=max; i++ )
	{
		var s = getCfg("sambaList"+i);
	
		if(s.length > 0)
		{
			var usernamestr =decomList(s,7,1,";");
			var passwdstr=decomList(s,7,2,";");
			if ( decomListLen(s,";") >= 4 )
   				pathstr=decomList(s,7,3,";");
			else
				pathstr="/var/mnt";
   			/*var read = parseInt(decomList(s,7,4,";"),10) ;
   			var write = parseInt(decomList(s,7,5,";"),10) ;
   			var browse = parseInt(decomList(s,7,6,";"),10) ;*/
   			var chk=parseInt(decomList(s,7,0,";"),10) ;      
	     
			nn="";
			if ( pathstr=="" || pathstr=="/" ) pathstr="/var/mnt";
			for(j=0; j<pathstr.length;j++ )
			{
				nn += pathstr.charAt(j);
				if ( j == 20 )
				{
					nn += '...';
					break;
				}
			}
			
			pp="";
			for(j=0; j<passwdstr.length;j++ )
			{
				pp += '*';
			}
			
			m+='<option value=' + i + '>';
			m += usernamestr + ' : ';
			m += pp + ' => ' + nn + ' => ';
			
			if ( chk )
				m += share.enable;
			else
				m += share.disable;
        
		}
	}
	
	m += '</select>';

	m += '<tr><td align=right><INPUT class=mainbutton name=delSelButton id="delSelButton" type=button value=' + share.delselect + ' disabled onClick=delSelected(this.form)>';
	m += '<INPUT class=mainbutton type=button value=' + share.delall + ' onClick=delAll(this.form)>';
	m += '<span id="btnNew" style="visibility: hidden">';
	m += '<INPUT type=button class=mainbutton value=' + share.addnew + ' onClick=AddNewEntry(this.form)>';
 	m += '</span>';

	m += '</table>';
	
	document.getElementById("List").innerHTML = m;
}	
DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
