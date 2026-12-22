<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

var arpTable = "<% cur_connected_sta(); %>";
var arpArray = arpTable.split(';');

var max=64;
addCfg("AccessControlList0", "AccessControlList0", "<% nvram_get("AccessControlList0"); %>");
addCfg("AccessPolicy0", "AccessPolicy0", <% nvram_get("AccessPolicy0"); %>);

var http_client_mac = "<% show_http_clientmac(""); %>";
var macarray_len = 0;
var edit_enable = 0;
var edit_array = 0;

<% runtime_var(); %>

function init(f)
{	
	showList();
	
	cfg2Form(f);

}


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<input type=hidden name=AccessControlList0 value="">

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=1 cellPadding=0 border=0 width=100%><TR><TD colspan=4 class=titleCell><B><script type="text/javascript">Capture(share.wlaclmacmacfilter)</script><br><br></B>
<TR class=textCell>
	<TD width=130><script type="text/javascript">Capture(share.wlaclmacmacfilter)</script> 
	<TD><input type=radio name=AccessPolicy0 value=0 onclick=EnList(this.form)><script type="text/javascript">Capture(share.disable)</script>
	<TD><input type=radio name=AccessPolicy0 value=1 onclick=EnList(this.form)><script type="text/javascript">Capture(share.wlaclmacallowpass)</script>
	<TD><input type=radio name=AccessPolicy0 value=2 onclick=EnList(this.form)><script type="text/javascript">Capture(share.wlaclmacforbidpass)</script>
	<TD width=161>&nbsp;</TD>
	<TD width=99>&nbsp;</TD>
			
<TR><TD colspan=4><hr>	
<TR><TD colspan=4 class=titleCell><B><script type="text/javascript">Capture(share.wlaclmacmaclistmanage)</script><br><br></B>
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
	
	<tr><td><script type="text/javascript">Capture(share.aclmacmacchoose)</script>
    	<td>
		<select name=selectMAC size=1  onChange=fillin(this.value)>
        <option value=1 selected><script type="text/javascript">Capture(share.aclmacmanualsetup)</script></option>
        <script>
        for (i=0;i<arpArray.length;i++) 
       {
       		var ss = arpArray[i].split(',');
       		if (ss[0].length < 8)
       			continue;
					var mmm = '<option VALUE='+(i+2)+'> ' + ss[0] + '</option>';
					document.write(mmm);
				}
				</script>
        </select>
	<tr><td width=100> <td align=left>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=button class=mainbutton name=addEntry id="addtolist1" onClick=addMac(combinMAC2(mac));><script type="text/javascript">document.getElementById("addtolist1").value=share.addtolist</script></td>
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
var settings = f.AccessControlList0.value;

var macArray = settings.split(';');

function showList() {	
	var m = '<table width=503 border="0" cellpadding="2" cellspacing="2">	';
	 m += '<tr><td align=right style="margin-left:12px">';
	 m += '	<select multiple id=maclist name=mac_t size=9 onchange=ChangeTable(this) style="width:90%;">';
  
	 for(var i=0; i<macArray.length; i++ ) 
   {		
   		if ( macArray[i]=="" || macArray[i].length<16 ) continue;
      m+='<option value=' + i + '>';
			m += macArray[i];			
			m+='</option>';
	 }
	m += '</select>';
	m += '</TABLE>';
	document.getElementById("List").innerHTML = m;
}


function submitF(f) 
{
		var allow_self = 0;
		var maccount = 0;
	/*		
		if (f.AccessPolicy0[1].checked)
		{
			for (var ii=0;ii<macArray.length; ii++)
			{
				if (macArray[ii].length < 16)
						continue;
				maccount++;
			
				if (macArray[ii] == http_client_mac)
				{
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
		
		if (f.AccessPolicy0[2].checked)
		{
			allow_self = 0;
			for (var ii=0;ii<macArray.length; ii++)
			{
				if (macArray[ii].length < 16)
					continue;
				if (macArray[ii] == http_client_mac)
				{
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
	*/
	f.AccessControlList0.value = "";
	for (var i=0;i<macArray.length; i++)
	{
		if ( macArray[i]=="" || macArray[i].length < 16 ) continue;
		f.AccessControlList0.value += macArray[i] + ";";
	}
	
	if (f.AccessPolicy0[0].checked)
		f.AccessPolicy0.value=0;
	else if (f.AccessPolicy0[1].checked)
		f.AccessPolicy0.value=1;
	else
		f.AccessPolicy0.value=2;
		
	f.submit_button.value = "wlan_access";

	f.action.value = "Apply";

  f.submit();
}

function fillin(m)
{
	f = document.frmSetup;
	var s;
	
	if(m ==1){
		for (var i=0;i<6;i++) f.mac[i].value='';
		return;
	}
	
	s=arpArray[m-2].split(',');
	
	decomMAC2(f.mac, s[0], 0);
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
		
	edit_enable = 1;
	edit_array = k;
}

function delMac(k)
{
	rmEntry(macArray,k);
	showList();
	
}



function addMac(mac)
{
	var f = document.frmSetup;
	var en = 0;
	
	if ((http_client_mac == mac) && (f.AccessPolicy0[2].checked))
			if (!confirm(share.aclmacconfirdispcuse))
			{
				for (var i=0;i<6;i++) 
					f.mac[i].value='';
				return;
			}
	
	if (mac=="") { alert(share.alermacnotnull); return }
	if (!macsCheck(mac,' '+share.macaddress)) return ;
	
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
	

	if(macArray[macArray.length - 1]!='' && edit_enable == 0)
			macArray.length++;
	if (edit_enable == 0)
	{
			macArray[macArray.length - 1] = f.mac[0].value + ":" + f.mac[1].value + ":" + f.mac[2].value + ":" + 
								f.mac[3].value + ":" + f.mac[4].value + ":" + f.mac[5].value ;			
	}
	else
			macArray[edit_array] = f.mac[0].value + ":" + f.mac[1].value + ":" + f.mac[2].value + ":" + 
								f.mac[3].value + ":" + f.mac[4].value + ":" + f.mac[5].value ;						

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
