<HTML>
<HEAD>
<META http-equiv="Pragma" content="no-cache">
<% html_charset(); %>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT language=JavaScript>


addCfg("url_filter_enable","UrlEnDis",<% nvram_get("url_filter_enable"); %>);
addCfg("url_filter_allow", "UrlAllow", <% nvram_get("url_filter_allow"); %>);

<% runtime_var(); %>

<% url_filter_list(""); %>

var max=50;
var edit_enable = 0;
var edit_array= 0;

function selUrl(f)
{
	f = document.frmSetup;
	
	if (f.url_filter_enable[0].checked)
	{
		f.url_filter_allow[0].disabled = true;
		f.url_filter_allow[1].disabled = true;
		f.addEntry.disabled = true;
		f.url_name.disabled = true;
	
	}
	else
	{
		f.url_filter_allow[0].disabled = false;
		f.url_filter_allow[1].disabled = false;
		f.addEntry.disabled = false;
		f.url_name.disabled = false;
	}
}
function init(f){
	var en = <% nvram_get("url_filter_enable"); %>;
	if (en == 0)
	{
		f.url_filter_allow[0].disabled = true;
		f.url_filter_allow[1].disabled = true;
		f.addEntry.disabled = true;
		f.url_name.disabled = true;
	}
	else
	{
		f.url_filter_allow[0].disabled = false;
		f.url_filter_allow[1].disabled = false;
		f.addEntry.disabled = false;
		f.url_name.disabled = false;
	}
	showList();
	
	cfg2Form(f);	
}


</SCRIPT>
<LINK rel=stylesheet type=text/css href=style.css>
</HEAD>
<BODY onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=url_filter_list value="">
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(share.aclsitesitecontrol)</script></B>

<tr><td width=100><script type="text/javascript">Capture(share.aclsitesitecontrol)</script><td colspan=2>
                    <input type=radio name=url_filter_enable value=0 onClick=selUrl(this.form)><script type="text/javascript">Capture(share.disable)</script>
	<input type=radio name=url_filter_enable value=1 onClick=selUrl(this.form)><script type="text/javascript">Capture(share.enable)</script>
 <tr>
            <td><script type="text/javascript">Capture(share.aclsiteaccessright)</script>
                <td nowrap><input type=radio name=url_filter_allow value=0><script type="text/javascript">Capture(share.aclsitejustforbid)</script>
	<input type=radio name=url_filter_allow value=1><script type="text/javascript">Capture(share.aclsitejustallow)</script>
									 
          
            <tr>
            <td><script type="text/javascript">Capture(share.aclsitespecifysite)</script>
                <td nowrap><input type=text name=url_name size=32 maxlength=128 value=>
	<tr><td><td><p>&nbsp;</p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	      <input type=button name=addEntry class=mainbutton id="addtol" onclick=AddOneEntry()>
	      <script type="text/javascript">document.getElementById("addtol").value=share.addtolist</script>
	</TABLE>
	

<div id=List></div>
	

	

</td>
</tr>
<SCRIPT>

var f = document.frmSetup;
addCfg("url_filter_list", "url_filter_list", "<% nvram_get("url_filter_list"); %>");

cfg2Form(f);

var settings = f.url_filter_list.value;

var url_array = settings.split(';');

showList();

function showList()
{
		var i;
		var m = '<table width=503 border="0" cellpadding="2" cellspacing="2">';
	 m += '<tr><td align=center>';
				m += '<select multiple id=url_m name=url_multi size=9 onchange=ChangeTable(this) style=\"width:70%;\">';
		for (i = 0; i < url_array.length; i++)
		{
			if (!url_array[i])
				continue;
			if (url_array[i] == '')
				continue;
			m+='<option value=' + i + '>';
			m += url_array[i];
			m+='</option>';
		}
		m+='</select>';
		m += '<tr><td align=center><INPUT type=button class=mainbutton id=delsel name=delSelButton value='+share.delselect+' disabled onClick=delSelected(this.form)>';
	  	m += '<INPUT type=button value=\'' + share.delall + '\' class=mainbutton onClick=delAll(this.form)>';
		m += '<span id="btnNew" style="visibility: hidden">';
		m += '<INPUT type=button value=\''+share.addnew+'\' class=mainbutton onClick=AddNewEntry()>';
	 	m += '</span>';

		m += '</table>';
		document.getElementById("List").innerHTML = m;
}
function DelEntry(index)
{
	url_array[index]='';
	showList();
}
function EditEntry(index)
{
	f = document.frmSetup;
	f.url_name.value = url_array[index];
	edit_enable = 1;
	edit_array = index;
}
function reset_value()
{
    f = document.frmSetup;
	f.url_name.value="";
}

function ChangeTable(t)
{
    f = document.frmSetup;
	EditEntry(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	document.getElementById("delsel").disabled = false;
}
function delSelected(t)
{
	f = document.frmSetup;	
	
	var i=document.getElementById("url_m").selectedIndex;
	DelEntry(i);
	reset_value();
	f.addEntry.value = share.addtolist;
	document.getElementById("delsel").disabled = true;
}
function delAll(t)
{
    f = document.frmSetup;
	url_array.length = 0;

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

function AddOneEntry()
{
    f = document.frmSetup;
	var maxentry = 50;
		if (url_array.length > 50)
		{
			alert(share.alerequipmentsupportadd50rules);
			return;
		}
	if(url_array[url_array.length - 1]!='' && edit_enable == 0)
			url_array.length++;
	if (edit_enable == 0)
	{
		url_array[url_array.length-1] = f.url_name.value;
	}
	else if (edit_enable == 1)
		url_array[edit_array] = f.url_name.value;
	f.addEntry.value = share.addtolist;
	edit_enable = 0;
	edit_array = 0;
	showList();
	reset_value();	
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

function submitF()
{
	tidy(url_array);
	f.url_filter_list.value='';
	for(var i=0; i<url_array.length; i++)
	{
		if (!url_array[i])
				continue;
			if (url_array[i] == '')
				continue;
		f.url_filter_list.value += url_array[i] + ';' ;
	}
	f.submit_button.value = "acl_site_mode";

	f.action.value = "Apply";

  f.submit();
}

DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script> 
</BODY></HTML>
