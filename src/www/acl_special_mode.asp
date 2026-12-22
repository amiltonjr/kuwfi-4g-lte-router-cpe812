<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>
<% port_trigger_list(""); %>

var edit_enable = 0;
var edit_array = 0;
var max=30;

<% runtime_var(); %>

function adjustApp()
{
	var k=0;
	
	
	for(var i=1; i<=max; i++ )
	{
	
		var uf=getCfg("clientList"+i);
		var t=uf.split(";");
		
		if (t.length>=6)
		{
			if ( t[2]=='' || t[3]=='' || t[4]=='' || t[5]=='' || t[6]=='' || t[7]=='' ) 
			{
				for(j=i; j<max; j++ )
				{
					m=getCfg("clientList"+(j+1));
					setCfg("clientList"+j, m ); 
				}
				setCfg("clientList"+max, "" ); 				
			}
		}
		else
		{
			for(j=i; j<max; j++ )
			{
				m=getCfg("clientList"+(j+1));
				setCfg("clientList"+j, m ); 
			}
			setCfg("clientList"+max, "" ); 
		}
		
	}
}
function submitF(f)
{ 
	var url,s;

f.port_trigger_list.value = "";
f.port_trigger_enable.value = "0";

for (var i = 1; i <= max; i++)
  {
  	var uf = getCfg("clientList"+i);
  	if (uf == "")
  		continue;
  	if (f.port_trigger_list.value != "")
  		f.port_trigger_list.value += "#";
  	f.port_trigger_list.value += uf;
  	f.port_trigger_enable.value = "1";
  	
  }  	
  
	f.submit_button.value = "acl_special_mode";
	
	f.action.value = "Apply";

  f.submit();
}



function addSpeApp()
{ 
	var f = document.frmSetup;
	
	var url,s;
if (!pmapCheck(f.elements["pport"],share.sysserspecialminvaloutportmess1)) return ; if (!rangeCheck(f.elements["start2"],1,65535,share.sysserspecialminvalstartportmess1)) return ; if (!rangeCheck(f.elements["end2"],1,65535,share.sysserspecialminvalendportmess1)) return ; if(Number(f.elements["start2"].value)>Number(f.elements["end2"].value)) { alert(share.sysserspecialmalertriggeredstartportendport); return ; }
if ( f.fun.checked==true ) s = 1;
else s = 0;
url = s + ";" + f.appname.value + ";" + f.pport.value + ";" + "tcp/udp;"+ f.start2.value + "-" + f.end2.value + ";" + "tcp/udp";

if (edit_enable == 1)
  {
  	setCfg("clientList"+edit_array,url);
  	var tmpname = "clientList" + edit_array;
  	addCfg(tmpname, "tmp client name", url);
  }
  else
  {
  	for (var i = 1; i <= max; i++)
  	{
  		var uf = getCfg("clientList"+i);
  		if (uf == "")
  		{
  			setCfg("clientList"+i,url);
  			var tmpname = "clientList" + i;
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
	f.start2.value = "";
	f.end2.value = "";
	f.pport.value = "";
	f.fun.checked = false;
	f.appname.value ="";
}






function init(f)
{
	showList();
}


</SCRIPT></head><body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<input type=hidden name=port_trigger_list value="">
<input type=hidden name=port_trigger_enable value="">


<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD class=titleCell colspan=2><B><script type="text/javascript">Capture(share.sysserspecialmspeapplication)</script></B>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sysserspecialmapname)</script>:<TD width=450><input name=appname size=20 maxlength=16>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sysserspecialmtriggerPort)</script>: <TD>
	<input name=start2 size=5 maxlength=5 onchange=PortCheck(this)>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	<input name=end2 size=5 maxlength=5 onchange=PortCheck(this)>
<TR class=textCell><TD><script type="text/javascript">Capture(share.sysserspecialmpport)</script>: <TD><input name=pport size=20 maxlength=64>
<TR class=textCell><TD><script type="text/javascript">Capture(share.enable)</script>: <TD><INPUT name=fun type=checkbox>
<tr><td><td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=button class=mainbutton name=addEntry id="addtolist1" onclick=addSpeApp()><script type="text/javascript">document.getElementById("addtolist1").value=share.addtolist</script>
</TABLE>

<div id=List></div>


</td>
</tr>
<SCRIPT>
	
function EditSpeApp(i)
{
	var f = document.frmSetup;
	
	var s = getCfg("clientList"+i);
		if(s.length > 0)
		{
			var descstr =decomList(s,6,1,";");
			var tpsstr=decomList(decomList(s,6,4,";"),2,0,"-");
   			var tpestr=decomList(decomList(s,6,4,";"),2,1,"-");
   			var pportstr = decomList(s,6,2,";");
   			var chk=parseInt(decomList(s,6,0,","),10) ;      
	
			
			f.appname.value =descstr;
			f.start2.value = tpsstr;
			f.end2.value = tpestr;
		
			nn="";
			for(j=0; j<pportstr.length;j++ )
			{
				nn += pportstr.charAt(j);
				if ( j == 20 )
				{
					nn += '...';
					break;
				}
			}
		
				f.pport.value = nn;
			if (chk)
				f.fun.checked = true;
			else
				f.fun.checked = false;
				     
       edit_enable = 1;
       edit_array = i;
		}
}

function ChangeTable(t)
{
	f = document.frmSetup;

	EditSpeApp(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	document.getElementById("delsell").disabled = false;
}
function delSelected(t)
{
	var f = document.frmSetup;
	var i=document.getElementById("apel").selectedIndex;
	var iii = i + 1;
	
	setCfg("clientList"+iii,"");
	var tmpcname = "clientList"+iii;
	addCfg(tmpcname, "delslec", "");
	f.addEntry.value=share.addtolist;
	reset_value();
	document.getElementById("delsell").disabled = true;
	showList();
}
function delAll(t)
{
	f = document.frmSetup;
	for (var i = 1; i <= max; i++)
	{
		setCfg("clientList"+i,"");
		var tmpcname = "clientList"+i;
		addCfg(tmpcname, "delslec", "");
	}
	f.addEntry.value=share.addtolist;
		showList();
	reset_value();
}
function AddNewEntry()
{
	f = document.frmSetup;
	edit_enable = 0;
	edit_array = 0;
	
	showList();
	reset_value();
	document.getElementById("btnNew").style.visibility ="hidden";
	f.addEntry.value=share.addtolist;
	document.getElementById("delsell").disabled = true;
}

function showList()
{
	var m = '';
	 m = '<table width=503 border="0" cellpadding="2" cellspacing="2">';

	m += '<tr><td align=right><select multiple id=apel name=speapp_t size=9 onchange=ChangeTable(this) style=\"width:90%;\">';



for(var i=1; i<=max; i++ )
	{
		var s = getCfg("clientList"+i);
		if(s.length > 0)
		{
			var descstr =decomList(s,6,1,";");
			var tpsstr=decomList(decomList(s,6,4,";"),2,0,"-");
   			var tpestr=decomList(decomList(s,6,4,";"),2,1,"-");
   			var pportstr = decomList(s,6,2,";");
   			var chk=parseInt(decomList(s,6,0,","),10) ;      
	
			m+='<option value=' + i + '>';
			m += descstr + ' => ';
			m += tpsstr + '-' + tpestr + ' => ';
			
				     
			nn="";
			for(j=0; j<pportstr.length;j++ )
			{
				nn += pportstr.charAt(j);
				if ( j == 20 )
				{
					nn += '...';
					break;
				}
			}

			m += nn + ' => ';
	
			if ( chk )
				m += share.enable;
			else
				m += share.disable;
        
		}
	}
	
	m += '</select>';

	m += '<tr><td align=right><INPUT class=mainbutton id=delsell name=delsel Button type=button value='+share.delselect+' disabled onClick=delSelected(this.form)>';
	m += '<INPUT class=mainbutton type=button value='+share.delall+' onClick=delAll(this.form)>';
	m += '<span id="btnNew" style="visibility: hidden">';
	m += '<INPUT type=button class=mainbutton value='+share.addnew+' onClick=AddNewEntry()>';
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
