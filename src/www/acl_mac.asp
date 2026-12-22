<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>


var arpTable = "<% get_arp_table(); %>";
//arpTable = "00:00:12:32:32:a3,test1;00:33:aa:bb:cc:d2,test2";
var arpArray = arpTable.split(';');

var max=100;
addCfg("mac_filter_list", "mac_filter_list", "<% nvram_get("mac_filter_list"); %>");
addCfg("mac_filter_enable", "filter enable", <% nvram_get("mac_filter_enable"); %>);
addCfg("mac_filter_allow", "mac_filter_allow", <% nvram_get("mac_filter_allow"); %>);
addCfg("mac_filter_default_op", "mac_filter_default_op", <% nvram_get("mac_filter_default_op"); %>);


var mac_enable = <% nvram_get("mac_filter_enable"); %>;
var mac_allow = <% nvram_get("mac_filter_allow"); %>; //0 for allow, 1 for deny
var mac_default_op = <% nvram_get("mac_filter_default_op"); %>;
var searchMac = "<% search_mac_by_ip(""); %>";
var searchflag = <% search_mac_flag(""); %>;
var http_client_mac = "<% show_http_clientmac(""); %>"; //"<% nvram_get("http_client_mac"); %>";
var macarray_len = 0;
var edit_enable = 0;
var edit_array = 0;

<% runtime_var(); %>

function init(f)
{	
	showList();
	if (searchflag == 1)
	{
		var sss = searchMac.split(";");
		if (sss[0] == '1')
		{
			var mmm = sss[1].split(":");
			
			f.desc.value = sss[2];
			for (var i=0;i<6;i++) 
				f.mac[i].value = mmm[i];
		}
		else
		{
				f.desc.value = share.aclmacnotfindmac;
		}
	}
	
	cfg2Form(f);	
}


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<input type=hidden name=mac_filter_list value="">

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=1 cellPadding=0 border=0 width=100%><TR><TD colspan=4 class=titleCell><B><script type="text/javascript">Capture(share.aclmacmacfilter)</script><br><br></B>
<TR class=textCell>
	<TD width=130><script type="text/javascript">Capture(share.aclmacmacfilter)</script> 
	<TD ><input type=radio name=mac_filter_enable value=1 onclick=EnList(this.form)><script type="text/javascript">Capture(share.enable)</script>
	<TD><input type=radio name=mac_filter_enable value=0 onclick=EnList(this.form)><script type="text/javascript">Capture(share.disable)</script>
	<TD width=161>&nbsp;</TD>
	<TD width=99>&nbsp;</TD>
<TR class=textCell>
	<TD><script type="text/javascript">Capture(share.aclmacnotaddmacdefop)</script>
	<TD><input type=radio name=mac_filter_default_op value=0 ><script type="text/javascript">Capture(share.aclmacallowpass)</script>
	<TD><input type=radio name=mac_filter_default_op value=1 ><script type="text/javascript">Capture(share.aclmacforbidpass)</script>
	<TD width=161>&nbsp;</TD>
	<TD width=99>&nbsp;</TD>	

<TR class=textCell>
	<TD><script type="text/javascript">Capture(share.aclmacaddmacstatuschoose)</script> 
	<TD><input type=radio name=mac_filter_allow value=1 ><script type="text/javascript">Capture(share.aclmacforbid)</script>
	<TD><input type=radio name=mac_filter_allow value=0 ><script type="text/javascript">Capture(share.aclmacallow)</script>
	<TD width=161>&nbsp;</TD>
	<TD width=99>&nbsp;</TD>		
	
<TR><TD colspan=4><hr>	
<TR><TD colspan=4 class=titleCell><B><script type="text/javascript">Capture(share.aclmacmaclistmanage)</script><br><br></B>
</TABLE>


<table width=100% border="0" cellpadding="2" cellspacing="2">
	<tr><td width=130><script type="text/javascript">Capture(share.macaddress)</script> 
    	<td colspan=2>
		<input name=mac type=text size=2 maxlength=2 onchange=macCheck41(this)>:
		<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
		<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
		<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
		<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
		<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>
	<tr><td><script type="text/javascript">Capture(share.username)</script>
    	<td>
		<input name=desc type=text size=16 maxlength=63>
	<tr><td><script type="text/javascript">Capture(share.aclmacmacchoose)</script>
    	<td>
		<select name=selectMAC size=1  onChange=fillin(this.value)>
        <option value=1 selected><script type="text/javascript">Capture(share.aclmacmanualsetup)</script></option>
        <option value=0><script type="text/javascript">Capture(share.aclmacsearchmac)</script></option>
        <script>
        for (i=0;i<arpArray.length;i++) 
       {
       		var ss = arpArray[i].split(',');
       		if (ss[0].length < 16)
       			continue;
					var mmm = '<option VALUE='+(i+1)+'> ' + ss[0] + '</option>';
					document.write(mmm);
				}
				</script>
        </select>
	<tr><td><script type="text/javascript">Capture(share.enable)</script> 
    	<td>
		<input type=checkbox name=enable value=0>
	<tr><td width=100> <td align=left>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=button class=mainbutton name=addEntry id="addtolist1" onClick=addMac(combinMAC2(mac),desc);><script type="text/javascript">document.getElementById("addtolist1").value=share.addtolist</script></td>
</table>		
		<div id=List></div>	

	<tr><td align=center><INPUT type=button class=mainbutton name=delSelButton id="delselect1" disabled onClick=delSelected(this.form)>
	<INPUT type=button class=mainbutton id="delall1" onClick=delAll(this.form)>
	<span id="btnNew" style="visibility: hidden">
	<INPUT type=button class=mainbutton id="addnew1" onClick=AddNewEntry()>
    <script type="text/javascript">document.getElementById("delselect1").value=share.delselect;document.getElementById("delall1").value=share.delall;document.getElementById("addnew1").value=share.addnew</script>
</span>


</td>
</tr>
<SCRIPT>
		
var f = document.frmSetup;
cfg2Form(f);
var settings = f.mac_filter_list.value;

var macArray = settings.split(';');
function showList() {	
	var m = '<table width=503 border="0" cellpadding="2" cellspacing="2">	';
	 m += '<tr><td align=right style="margin-left:12px">';
	 m += '	<select multiple id=maclist name=mac_t size=9 onchange=ChangeTable(this) style="width:90%;">';
  
	 for(var i=0; i<macArray.length; i++ ) 
   {
      var s = macArray[i].split(',');
			if (s[0].length < 16)
				continue;
				
      m+='<option value=' + i + '>';
			m += s[0] + ' => ';
			if ( s[1]=='' )
				m += ' ';
			else
				m += s[1];
			m += ' => ';
			if (s[2] == '1')
				m += share.enable;
			else
				m += share.notenable;
			
			m+='</option>';
	 }
	m += '</select>';
	m += '</TABLE>';
	document.getElementById("List").innerHTML = m;
}


function submitF(f) 
{
	if (f.mac_filter_enable[0].checked)
	{
		if (f.mac_filter_default_op[1].checked && f.mac_filter_allow[0].checked)
		{
			alert(share.aclmacalerdefaultopnotalldis);
			return;
		}
		
		if (f.mac_filter_default_op[0].checked && f.mac_filter_allow[1].checked)
		{
			alert(share.aclmacalerdefaultopnotallena);
			return;
		}
	}

	if (f.mac_filter_enable[0].checked)
	{
		var allow_self = 0;
		var enable_self = 0;
		var maccount = 0;
		if (f.mac_filter_allow[1].checked && f.mac_filter_allow[1].checked)
		{
			
			
			for (var ii=0;ii<macArray.length; ii++)
			{
				var sss = macArray[ii].split(",");
				if (sss[0].length < 16)
					continue;
					maccount++;
				if (sss[0] == http_client_mac)
				{
					if (sss[2] == '1')
						allow_self = 1;
					break;
				}
			}
			if (maccount < 1)
			{
				alert(share.aclmacalerenablelistnotnull);
				return;
			}
			if (allow_self == 0)
			{
				if (!confirm(share.aclmacconfirdispcuse))
					return;
			}
		}
		
		
		if (f.mac_filter_allow[0].checked && f.mac_filter_allow[0].checked)
		{
			
			allow_self = 0;
			for (var ii=0;ii<macArray.length; ii++)
			{
				var sss = macArray[ii].split(",");
				if (sss[0].length < 16)
					continue;
				if (sss[0] == http_client_mac)
				{
					if (sss[2] == '1')
						allow_self = 1;
					break;
				}
			}
			if (allow_self == 1)
			{
				if (!confirm(share.aclmacconfirdispcuse))
					return;
			}
		}
	}
	f.mac_filter_list.value = "";
	
	for (var i=0;i<macArray.length; i++)
	{
		var s = macArray[i].split(",");
			if (s[0].length < 16)
				continue;
		f.mac_filter_list.value += macArray[i] + ";";
	}
	
	if (f.mac_filter_enable[0].checked)
		f.mac_filter_enable.value=1;
	else
		f.mac_filter_enable.value=0;
	
	f.submit_button.value = "acl_mac";

	f.action.value = "Apply";

  f.submit();
}

function popupWinNew()
{
	
	var page="pop_mac.asp";
	
	
	win = window.open(page,share.aclmacmacserch,
            'width=360,height=200,toolbar=no,status=no,scrollbars=no,resizable=no,menubar=no');
}


function fillin(m)
{
	f = document.frmSetup;
	var s;
	
	
	if(m ==0){
		for (var i=0;i<6;i++) f.mac[i].value='';
		f.desc.value='';
		popupWinNew();
		return;
	}
	s=arpArray[m-1].split(',');
	
	decomMAC2(f.mac, s[0], 0);
	f.desc.value=s[1];
}

function disMac(k)
{
	
	var f = document.frmSetup;
	var en = 0;

		if (f.nameA[k].checked)
			en = 1;
	
	var ss = macArray[k].split(",");	
	
	
	macArray[k] = ss[0] + "," + ss[1] + "," + en;
	
}	

function DelEntry(index)
{
	
	rmEntry(macArray,index);

	showList();
}
function EditEntry(index)
{
	
	EditMac(index);
}
function reset_value()
{
	f = document.frmSetup;
	for (var i=0;i<6;i++) f.mac[i].value='';
		f.desc.value='';
	f.enable.checked = false;
}

function ChangeTable(t)
{
	f = document.frmSetup;

	EditEntry(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	f.delSelButton.disabled = false;
}
function delSelected(t)
{
	
	
	var i=document.getElementById("maclist").selectedIndex;
	DelEntry(i);	
	f.addEntry.value = share.addtolist;
	reset_value();
	f.delSelButton.disabled = true;
}
function delAll(t)
{
	f = document.frmSetup;
	for(var i=0; i <= t.length; i++)
	{
		macArray[i]='';
	}
	macArray.length = 0;

	f.addEntry.value = share.addtolist;
	showList();
	f.delSelButton.disabled = true;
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


function EditMac(k)
{
	var editList = macArray[k];
	
	var str = editList.split(",");
	var macValue = str[0];
	var tmpMac = macValue.split(":");
	
	var f = document.frmSetup;
	f.mac[0].value = tmpMac[0];
	f.mac[1].value = tmpMac[1];
	f.mac[2].value = tmpMac[2];
	f.mac[3].value = tmpMac[3];
	f.mac[4].value = tmpMac[4];
	f.mac[5].value = tmpMac[5];
	
	f.desc.value = str[1];
	if (str[2] == '1')
		f.enable.checked = true;
	else
		f.enable.checked = false;
		
	edit_enable = 1;
	edit_array = k;
}

function delMac(k)
{
	rmEntry(macArray,k);
	showList();
	
}



function addMac(mac, desc)
{
	var f = document.frmSetup;
	var en = 0;
	
	if (f.mac_filter_allow[0].checked && f.mac_filter_allow[0].checked)
	{
		if ((http_client_mac == mac) && (f.enable.checked))
			if (!confirm(share.aclmacconfirdispcuse))
			{
				
				for (var i=0;i<6;i++) 
					f.mac[i].value='';
					f.desc.value='';
				return;
			}
	}
	
	if (mac=="") { alert(share.alermacnotnull); return }
	if (!macsCheck(mac,' '+share.macaddress)) return ;
	if (!scCheck(desc,share.notes)) return;
	if(macArray.length >= max){
		alert(share.aclmacalermaxmac+max);
		return;
	}
	
	if (edit_enable == 0)
	{
		if (macArray.toString().indexOf(mac) >=0) 
		{ 
			alert(share.alermacexist); 
			return; 
		}
	}
	if (f.enable.checked)
		en = 1;
	else
		en = 0;

	if(macArray[macArray.length - 1]!='' && edit_enable == 0)
			macArray.length++;
	if (edit_enable == 0)
	{
			
			macArray[macArray.length - 1] = f.mac[0].value + ":" + f.mac[1].value + ":" + f.mac[2].value + ":" + 
								f.mac[3].value + ":" + f.mac[4].value + ":" + f.mac[5].value  + "," + f.desc.value + "," + en;
			
	}
	else
			macArray[edit_array] = f.mac[0].value + ":" + f.mac[1].value + ":" + f.mac[2].value + ":" + 
								f.mac[3].value + ":" + f.mac[4].value + ":" + f.mac[5].value  + "," + f.desc.value + "," + en;						

	f.addEntry.value = share.addtolist;
	edit_enable = 0;
	edit_array = 0;
	
	showList();
	reset_value();
	f.delSelButton.disabled = true;
}

function EnList(f)
{
	

}

DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
