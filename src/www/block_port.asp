<HTML>
<HEAD>
<META http-equiv="Pragma" content="no-cache">
<% html_charset(); %>
<link rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT language=JavaScript>

<% runtime_var(); %>

</SCRIPT>
</HEAD>
<BODY leftMargin=0 topMargin=0 MARGINHEIGHT=0 MARGINWIDTH=0 link=#000000 vlink=#000000 alink=#000000 onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=submit_type>
<input type=hidden name=block_startip>
<input type=hidden name=block_endip>
<input type=hidden name=boc_blockport_list>
<input type=hidden name=action value="Apply">
	
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<!--------------------------------->

    	<TABLE width=600 cellSpacing=2 cellPadding=1 border=0>
<TR class=titleCell>
			<TD colspan=2 class="titleCell"> <B><script type="text/javascript">Capture(share.aclblockportblockportmana)</script></b>
    </TR>
 
    
    <tr>
    		
       <td><script type="text/javascript">Capture(share.ipaddr)</script>
       <td>
      		 	<script>
       			
       			var tmpipstr = netip[0] + '.' + netip[1] + '.';
       			document.write(tmpipstr); </script>
      			<input name=ip1 type=text size=3 maxlength=3>.
        		<input name=ip2 type=text size=3 maxlength=3> ~ <input name=ip3 type=text size=3 maxlength=3>.
        		<input name=ip4 type=text size=3 maxlength=3></td>
    
    <tr>  
     <td><script type="text/javascript">Capture(share.aclblockportporttype)</script>
     <td>
     		<input type=radio name=porttype value=0><script type="text/javascript">Capture(share.sourceport)</script>&nbsp;&nbsp;<input type=radio name=porttype value=1 checked><script type="text/javascript">Capture(share.distport)</script>
      <tr> 
        <td><script type="text/javascript">Capture(share.portrange)</script>
        <td>
        	<input type=text name=startport value='' size=5 maxlength=5> ~ <input type=text name=endport value='' size=5 maxlength=5>
      <tr>
        <td><script type="text/javascript">Capture(share.enable)</script>
        <td><input type=checkbox name=enable>
      <tr><td width="120">
        <td align=left>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <input class=mainbutton type=button name=addEntry id="addtolist1" onClick=addList(this.form)><script type="text/javascript">document.getElementById("addtolist1").value=share.addtolist</script>
        </td>
      </tr>

</TABLE>

<div id=List></div>

</td>
</tr>
<SCRIPT>


addCfg("boc_blockport_list", "boc_blockport_list", "<% nvram_get("boc_blockport_list"); %>");

var f = document.frmSetup;
cfg2Form(f);

var settings = f.boc_blockport_list.value;

var blockport_array = settings.split(';');


var edit_enable = 0;
var edit_array = 0;
var array_length = 0;

var max=20;


function init(f)
{
	showList();
}

function tidy(_array)
{
        for(var i=0; i<_array.length-1; i++)
        {
                if(_array[i]=='')
                {
                        for(var j=i+1; j<_array.length; j++)
                        {
                                if(_array[j]!='')
                                {
                                        _array[i]=_array[j];
                                        _array[j]="";
                                        break;
                                }
                        }
                }
        }
        var count=0;
        for(var i=0; i<_array.length; i++)
        {
                if(_array[i]=="") count++;
        }
        _array.length-=count;
}
function submitF(f) 
{
	tidy(blockport_array);
	f.boc_blockport_list.value='';
	for(var i=0; i<blockport_array.length; i++)
	{
		f.boc_blockport_list.value += blockport_array[i] + ';' ;
	}
	
	f.submit_button.value = "block_port";

	
	f.action.value = "Apply";

  f.submit();
	
	
}


function reset_value()
{
    f = document.frmSetup;
	f.ip1.value = '';
	f.ip2.value = '';
	f.ip3.value = '';
	f.ip4.value = '';
	f.startport.value = '';
	f.endport.value = '';
	f.enable.checked = false;
}

function delPort(k)
{
	blockport_array[k] = '';
	showList();
}

function editPort(k)
{
	
	var tmpport = blockport_array[k].split(':');
	f = document.frmSetup;

	tmpip = tmpport[0].split('-');
	tmpsipstr = tmpip[0].split('.');
	tmpeipstr = tmpip[1].split('.');
	f.ip1.value = tmpsipstr[2];
	f.ip2.value = tmpsipstr[3];
	f.ip3.value = tmpeipstr[2];
	f.ip4.value = tmpeipstr[3];	
	if (tmpport[1] == 0)
		f.porttype[0].checked = true;
	else
		f.porttype[1].checked = true;
	var tmppstr = tmpport[2].split('-');
	f.startport.value = tmppstr[0];
	f.endport.value = tmppstr[1];
	if (tmpport[3] == 0)
		f.enable.checked = false;
	else
		f.enable.checked = true;
	cfg2Form(f);	
	edit_enable = 1;
	edit_array = k;
	f.addEntry.value = share.addtolist;
}



function ChangeTable(t)
{
	f = document.frmSetup;

	editPort(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	document.getElementById("delsel").disabled = false;
}
function delSelected(t)
{
    f = document.frmSetup;
	var i=document.getElementById("kport").selectedIndex;	
	delPort(i);
	document.getElementById("delsel").disabled = true;
	f.addEntry.value = share.addtolist;
	reset_value();
}
function delAll(t)
{
	f = document.frmSetup;
    blockport_array.length = 0;
	showList();
	f.addEntry.value = share.addtolist;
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
	document.getElementById("delsel").disabled = true;
}

function addList(f)
{
    f = document.frmSetup;
	if (f.ip1.value == '' || f.ip2.value == '' || f.ip3.value == '' || f.ip4.value == '')
	{
		alert(share.aclblockportaleriprangenull);
		return;
	}
	f.block_startip.value = netip[0] + '.' + netip[1] + '.' + f.ip1.value + '.' + f.ip2.value;
	f.block_endip.value = netip[0] + '.' + netip[1] + '.' + f.ip3.value + '.' + f.ip4.value;
	
	if (!verifyIP2(f.block_startip,' '+share.sysserone2onenatinstarip)) 
			return ;
		
	if (!verifyIP2(f.block_endip,' '+share.endip)) 
			return ;
		if (!checkLansubnet(lan_ip, lan_netmask, f.block_startip.value))
		{
			alert(share.alersourceipandlan);
			return;
		}
		if (!checkLansubnet(lan_ip, lan_netmask, f.block_endip.value))
		{
			alert(share.alersourceipandlan);
			return;
		}
	
	var dd = parseInt(f.startport.value, 10);
		if (dd < 1 || dd > 65535)
		{
			alert(share.aclaccessalerportnuminv);
			f.startport.value = "";
			return;
		}
		dd = parseInt(f.endport.value, 10);
		if (dd < 1 || dd > 65535)
		{
			alert(share.aclaccessalerportnuminv);
			f.endport.value = "";
			return;
		}
		if (!validNumCheck(f.startport, ' '+share.aclblockportportmustdigit))
			return;
	
		if (!validNumCheck(f.endport, ' '+share.aclblockportportmustdigit))
			return;
	var en = 0;
	if (f.enable.checked)
		en = 1;	
	var ptype = 1;
	if (f.porttype[0].checked)
		ptype = 0;
	if(blockport_array[blockport_array.length - 1]!='' && edit_enable == 0)
			blockport_array.length++;
	if (edit_enable == 0)
	{
		blockport_array[blockport_array.length - 1] = f.block_startip.value + '-' + f.block_endip.value + ':'
			+ ptype + ':' + f.startport.value + '-' + f.endport.value + ':' + en;
		
	}
	else
	{
		blockport_array[edit_array] = f.block_startip.value + '-' + f.block_endip.value + ':'
			+ ptype + ':' + f.startport.value + '-' + f.endport.value + ':' + en;
	}	
	edit_array = 0;
	edit_enable = 0;
	showList();
	f.addEntry.value=share.addtolist;
	reset_value();
}

function showList() 
{
		
		
		var m = '<TABLE width=600 cellSpacing=2 cellPadding=1 border=0>';

		 m += '<tr><td width=80> <td>';
		m += '<select multiple id=kport name=blockport size=9 onchange=ChangeTable(this) style="width:90%;">';
	
		for (var i = 0; i < blockport_array.length; i++)
		{
			if (blockport_array[i] == '')
				continue;
			var tstr = blockport_array[i].split(':');
			
			m+='<option value=' + i + '>';
			m += tstr[0] + ' => ';
			if (tstr[1] == 0)
				m += share.sourceport + ' => ';
			else
				m += share.distport + ' => ';
			m += tstr[2] + ' => ';
			if (tstr[3] == 0)
				m += share.notenable;
			else
				m += share.enable;
			m+='</option>';
	  }
   
      
     m += '</select>';
     m += '<tr><td width=80><td  align=center><INPUT type=button class=mainbutton id=delsel name=delSelButton value='+share.delselect+' disabled onClick="delSelected(this.form);">';
			m += '<INPUT type=button value='+share.delall+' class=mainbutton onClick="delAll(this.form);">';
		m += 	'<span id="btnNew" style="visibility: hidden">';
		m += 	'<INPUT type=button value='+share.addnew+' class=mainbutton onClick="AddNewEntry();">';
		m += 	'</span>';
			
     m += '</TABLE>';
    	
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
