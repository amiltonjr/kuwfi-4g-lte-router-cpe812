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
<input type=hidden name=lannatip>
<input type=hidden name=wannatip>
<input type=hidden name=one2one_nat_list>
<input type=hidden name=action value="Apply">

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<!--------------------------------->

    	<TABLE width=600 cellSpacing=2 cellPadding=1 border=0>
<TR class=titleCell>
			<TD colspan=2> <B><script type="text/javascript">Capture(share.sysserone2onenatone2onefunmana)</script></b>
    </TR>
 
    
    <tr>
    		<td width=120></td>
       <td><script type="text/javascript">Capture(share.sysserone2onenatinstarip)</script>
       <td width=350><script>
       			
       			var tmpipstr = netip[0] + '.' + netip[1] + '.';
       			document.write(tmpipstr); </script>
      			<input name=lanip1 type=text size=3 maxlength=3>.
        		<input name=lanip2 type=text size=3 maxlength=3></td>
    
    <tr><td width=120>   
     <td><script type="text/javascript">Capture(share.sysserone2onenatoutstartip)</script>
     <td width=350>
     			<input name=wanip1 type=text size=3 maxlength=3>.
        		<input name=wanip2 type=text size=3 maxlength=3>.
        		<input name=wanip3 type=text size=3 maxlength=3>.
        		<input name=wanip4 type=text size=3 maxlength=3>
     <tr><td width=120>   
     <td><script type="text/javascript">Capture(share.sysserone2onenatipnum)</script>
     <td width=350>
     			<input name=ipnumber type=text size=3 maxlength=3>
      <tr><td width=120>
        <td><script type="text/javascript">Capture(share.enable)</script>
        <td width=350>
        	<input type=checkbox name=enable>
     <tr><td><td>
        <td>&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;
        <input class=mainbutton type=button name=addEntry id="addtolist1" onClick=addList(this.form)> <script type="text/javascript">document.getElementById("addtolist1").value=share.addtolist</script>
        &nbsp;&nbsp;&nbsp;&nbsp;
      </td>
        </tr>

</TABLE>

<div id=List></div>

</td>
</tr>
<SCRIPT>


addCfg("one2one_nat_list", "one2one_nat_list", "<% nvram_get("one2one_nat_list"); %>");

var f = document.frmSetup;
cfg2Form(f);

var settings = f.one2one_nat_list.value;

var nat_array = settings.split('#');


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
	tidy(nat_array);
	f.one2one_nat_list.value='';
	for(var i=0; i<nat_array.length; i++)
	{
		f.one2one_nat_list.value += nat_array[i] + '#' ;
	}
	
	f.submit_button.value = "one2onenat";

	
	f.action.value = "Apply";

  f.submit();
	
	
}


function reset_value()
{
    f = document.frmSetup;
	f.lanip1.value = '';
	f.lanip2.value = '';
	f.wanip1.value = '';
	f.wanip2.value = '';
	f.wanip3.value = '';
	f.wanip4.value = '';
	f.ipnumber.value = '';
	f.enable.checked = false;
}

function delPort(k)
{
	nat_array[k] = '';
	showList();
}

function editPort(k)
{
	
	var tmpstr = nat_array[k].split(':');
	f = document.frmSetup;

	lanipstr = tmpstr[0].split('.');
	if (!lanipstr[0])
		return;
	f.lanip1.value = lanipstr[2];
	f.lanip2.value = lanipstr[3];
	
	wanipstr = tmpstr[1].split('.');
	f.wanip1.value = wanipstr[0];
	f.wanip2.value = wanipstr[1];
	f.wanip3.value = wanipstr[2];
	f.wanip4.value = wanipstr[3];
	f.ipnumber.value = tmpstr[2];	
	if (tmpstr[3] == 0)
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
	var i=document.getElementById("blockl").selectedIndex;
	
	delPort(i);
	document.getElementById("delsel").disabled = true;
	f.addEntry.value = share.addtolist;
	reset_value();
}
function delAll(t)
{
	f = document.frmSetup;
    nat_array.length = 0;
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
	f.delSelButton.disabled = true;
}

function addList(f)
{
    f = document.frmSetup;
	if (nat_array.length > max)
	{
		alert(share.sysserone2onenatalerequipmentmax20);
		return;
	}
	if (f.lanip1.value == '' || f.lanip2.value == '')
	{
		alert(share.sysserone2onenatalerinstartipnull);
		return;
	}
	if (f.wanip1.value == '' || f.wanip2.value == '' || f.wanip3.value == '' || f.wanip4.value == '')
	{
		alert(share.sysserone2onenataleroutstartipnull);
		return;
	}	
	
	f.lannatip.value = netip[0] + '.' + netip[1] + '.' + f.lanip1.value + '.' + f.lanip2.value;
	f.wannatip.value = f.wanip1.value + '.' + f.wanip2.value + '.' + f.wanip3.value + '.' + f.wanip4.value;
	
	if (!verifyIP2(f.lannatip,' '+share.sysserone2onenatinstarip)) 
			return ;
		
	if (!verifyIP2(f.wannatip,' '+share.sysserone2onenatoutstartip)) 
			return ;
		if (!checkLansubnet(lan_ip, lan_netmask, f.lannatip.value))
		{
			alert(share.sysserone2onenataleriniplannot);
			return;
		}
	
	
	
	var dd = parseInt(f.ipnumber.value, 10);
		if (dd < 1 || dd > 65535)
		{
			alert(share.sysserone2onenataleripnuminval);
			f.ipnumber.value = "";
			return;
		}
		
		if (!validNumCheck(f.ipnumber, share.sysserone2onenatipmustdigit))
			return;
	
		
	var en = 0;
	if (f.enable.checked)
		en = 1;	
	if(nat_array[nat_array.length - 1]!='' && edit_enable == 0)
			nat_array.length++;
	if (edit_enable == 0)
	{
		nat_array[nat_array.length - 1] = f.lannatip.value + ':' + f.wannatip.value + ':' +
			 f.ipnumber.value +  ':' + en;
		
	}
	else
	{
		nat_array[edit_array] = f.lannatip.value + ':' + f.wannatip.value + ':' +
			 f.ipnumber.value +  ':' + en;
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
		m += '<select multiple id=blockl name=blockport size=9 onchange=ChangeTable(this) style="width:90%;">';
	
		for (var i = 0; i < nat_array.length; i++)
		{
			if (nat_array[i] == '')
				continue;
				
			var tstr = nat_array[i].split(':');
			
			m+='<option value=' + i + '>';
			
			var lstr = tstr[0].split('.');
			var lnum = Number(lstr[3]) + Number(tstr[2]) - 1;
			m += tstr[0] + '~' + lnum + ' => ';
			var wstr = tstr[1].split('.');
			var wnum = Number(wstr[3]) + Number(tstr[2]) - 1;
			m += tstr[1] + '~' + wnum + ' => ';
			m += tstr[2] + ' => ';
			if (tstr[3] == '1')
				m += share.enable;
			else
				m += share.notenable;
			
			 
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
