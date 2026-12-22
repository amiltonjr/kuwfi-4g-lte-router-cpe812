<HTML>
<HEAD>
<META http-equiv="Pragma" content="no-cache">
<% html_charset(); %>
<link rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT language=JavaScript>


addCfg( "dhcp_static_enable","dhcpstaticEn", <% nvram_get("dhcp_static_enable"); %>);
addCfg( "block_error_ip", "blockerrorip", <% nvram_get("block_error_ip"); %>);
addCfg( "block_no_mac", "blocknomac", <% nvram_get("block_no_mac"); %>);

<% get_ipmac_list(""); %>


var edit_enable = 0;
var edit_array = 0;
var array_length = 0;

var max=253;

var mList=new Array(
<% nvram_get("CurOnlineUser"); %>
);

var block_error_ip = "<% nvram_get("block_error_ip"); %>";
var block_no_mac = "<% nvram_get("block_no_mac"); %>";

var dhcpList=new Array();

var lanip="<% nvram_get("lan_ipaddr"); %>";
var lannetmask = "<% nvram_get("lan_netmask"); %>";
var netip = lanip.split(".");


var macList=new Array();
var macFilter;

<% runtime_var(); %>

function adjustSD()
{
	var k=0;
	
	
	for(var i=1; i<=max; i++ )
	{

		var uf=getCfg("ipmac"+i);
		var t=uf.split(";");
		
		if (t.length>=2)
		{
			if ( t[1]=='' || t[1]=='00:00:00:00:00:00'  ) 
			{
				for(j=i; j<max; j++ )
				{
					m=getCfg("ipmac"+(j+1));
					setCfg("ipmac"+j, m ); 
				}
				setCfg("ipmac"+max, "" ); 				
			}
		}
		else
		{
			for(j=i; j<max; j++ )
			{
				m=getCfg("ipmac"+(j+1));
				setCfg("ipmac"+j, m ); 
			}
			setCfg("ipmac"+max, "" ); 
		}
		
	}
}

function init(f)
{
	var t;
	var errorip = <% nvram_get("block_error_ip"); %>;
	var nomac = <% nvram_get("block_no_mac"); %>;
	cfg2Form(f);
	
	
	k=0;

        for (i=0;i<mList.length;i++)
	{
		var s=mList[i].split(";");
		if (s.length!=3) break;

		if (dhcpList.toString().indexOf(s[2]) >=0) continue;
		dhcpList[k]=mList[i];
		k++;
	}

	for ( i=0;i<max;i++)
	{
		var m=getCfg("ipmac"+(i+1));
	
		if (m=="") continue; //break;
		else macList[i]=m;
	}
	
	if (f.dhcp_static_enable[1].checked )
	{
	
		
		f.block_error_ip[0].disabled = true;
		f.block_error_ip[1].disabled = true;
		f.block_no_mac[0].disabled = true;
		f.block_no_mac[1].disabled = true;
	}
	
	showList();
  
}


function submitF(f) 
{
	form2Cfg(f);

	f.ipmaclist1.value = "";
		f.ipmaclist2.value = "";
		f.ipmaclist3.value = "";
		f.ipmaclist4.value = "";
		f.ipmaclist5.value = "";
	
	for (var i=0;i<macList.length;i++)
	{
		var t;
		if (macList[i])
		{
		  m = macList[i];
		}
		else
		{ 
			m = "";
			continue;
		}
		if ((i >= 0) && (i < 50))
			f.ipmaclist1.value += m + "#";
		else if ((i >= 50) && (i < 100))
			f.ipmaclist2.value += m + "#";
		else if ((i >= 100) && (i < 150))
			f.ipmaclist3.value += m + "#";
		else if ((i >= 150) && (i < 200))
			f.ipmaclist4.value += m + "#";
		else if ((i >= 200) && (i < 253))
			f.ipmaclist5.value += m + "#";
			//setCfg("ipmac"+(i+1),m);
	}
	
	if (f.dhcp_static_enable[0].checked )
	{
		
		if (f.block_no_mac[1].checked)
		{
			if (macList.length <= 0 || i == 0)
			{
				alert(share.lanboundipmacalernotbindipmacthroughmess1);
				return;
		  }
		}
	}
	else
	{
		
		f.block_error_ip.value=0;
		f.block_no_mac.value=0;
	}
	f.submit_button.value = "LAN_DHCP_static";

	
	f.action.value = "Apply";

  	f.submit();
	
	//subForm(f,'/goform/aspForm','DHCP',cPage);
}

function fillin(m)
{
	
}

function reset_value()
{
	f = document.frmSetup;
	var s;

	f.macaddr.value = '';
	f.ip1.value = '';
	f.ip2.value = '';
	f.content.value = '';
	f.enable.checked = false;
}

function delMac(k)
{
	rmEntry(macList,k);
	showList();
}

function editMac(k)
{
	var editList = macList[k];
	
	var str = editList.split(";");
	var macValue = str[1];
	//var tmpMac = macValue.split(":");
	var ipstr = str[0].split(".");
	
	var f = document.frmSetup;
	//f.mac[0].value = tmpMac[0];
	//f.mac[1].value = tmpMac[1];
	//f.mac[2].value = tmpMac[2];
	//f.mac[3].value = tmpMac[3];
	//f.mac[4].value = tmpMac[4];
	//f.mac[5].value = tmpMac[5];
	f.macaddr.value = macValue;
	
	f.ip1.value = ipstr[2];
	f.ip2.value = ipstr[3];
	
	f.content.value = str[2];
	if (str[3] == '1')
		f.enable.checked = true;
	else
		f.enable.checked = false;
	
	edit_enable = 1;
	edit_array = k;
	
		
}

function disMac(k)
{
	
	var f = document.frmSetup;
	var en = 0;

		if (f.nameA[k].checked)
			en = 1;

	var ss = macList[k].split(";");	

	
	
	macList[k] = ss[0] + ";" + ss[1] + ";" + ss[2] + ";" + en;
	
}	



function addMac(mac, ip1, ip2, content, enable)
{
	//var ds = <% nvram_get("dhcp_start"); %>;
	//var de = <% nvram_get("dhcp_end"); %>;
	var ipi;
	var disable;
	var nn;
	var f = document.frmSetup;

	if (enable.checked)
		disable = 1;
	else
		disable = 0;


		
	if(macList.length >= max){
		alert(share.lanboundipmacalermaxstaticip+max);
		return;
	}
	
	if (mac=="") { alert(share.alermacnotnull); return }
	if (!macsCheck(mac,' '+share.macaddress)) return ;
	
	var u=cutSpace(ip1);
	if ( u=='' )
	{
		alert(share.lanboundipmacalerinvalip);
		return;
	}
	u=cutSpace(ip2);
	if ( u=='' )
	{
		alert(share.lanboundipmacalerinvalip);
		return;
	}
	nn = Number(ip2.value);
	if (nn == 0 || nn == 255)
	{
		alert(share.lanboundipmacalerinvalip);
		return;
	}
	ipi = netip[0] + "." + netip[1] + "." + ip1.value + "." + ip2.value;

	if (!checkLansubnet(lanip, lannetmask, ipi))
	{
		alert(share.lanboundipmacaleriplannotonesegment);
		return;
	}
/*
	if ( ipi < ds || ipi > de )
	{
		alert('IP地址应该设置在起始地址到结束地址之间['+ds+'-'+de+'], 请重新输入.');
		return;
	}
	*/
	if (edit_enable == 0)
	{
		if (macList.toString().indexOf(mac) >=0) 
		{ 
			alert(share.alermacexist); 
			return; 
		}
	}
	
	for(var i=0; i<macList.length; i++ )
	{
		var s = macList[i].split(";");
		
		if(s.length >= 2)
		{
			if (edit_enable == 0)
			{
				if (s[0] == ipi )
				{
					alert(share.lanboundipmacaleripexist); 
					return;
				}
			}
		}
	}
	if (edit_enable == 0)
		macList[macList.length] = ipi + ';'  + mac +';' +content.value + ';' + disable;
	else
		macList[edit_array] = ipi + ';'  + mac +';' +content.value + ';' + disable;
	edit_enable = 0;
	edit_array = 0;
	f.addEntry.value = share.addtolist;
	reset_value();
	showList();
}



function ChangeTable(t)
{
	f = document.frmSetup;

	editMac(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	document.getElementById("delsel").disabled = false;
}
function delSelected()
{
	var i=document.getElementById("ipbind").selectedIndex;
	delMac(i);
	document.getElementById("delsel").disabled = true;
	f.addEntry.value = share.addtolist;
	reset_value();
}
function delAll(t)
{
	f = document.frmSetup;
	macList.length = 0;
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

function showList() 
{
		var array_length = 0;
		
		var m = '<TABLE width=600 cellSpacing=2 cellPadding=1 border=0>';

		 m += '<tr><td width=80> <td>';
		m += '<select multiple id=ipbind name=ipmac_bind size=9 onchange=ChangeTable(this) style="width:90%;">';
	 
	
    for(var i=0; i<macList.length; i++ )
		{
				var s = macList[i].split(";");
	
				if(s.length >= 2)
				{
						m+='<option value=' + i + '>';
						m += i + 1 + ' => ';
						m += s[0] + ' => ';
						m += s[1] + ' => ';
						if (s[3] == '1')
							m += share.enable;
					  else
							m += share.notenable;
						m += ' => ';
						m += (s[2]!='undefined'&&s[2]!=''?s[2]:'&nbsp;');
					  
				
				  m += '</option>';
			
				}
		}
      
     m += '</select>';
     m += '<tr><td width=120><td  align=center><INPUT type=button class=mainbutton id="delsel" name=delSelButton value='+share.delselect+' disabled onClick="delSelected();">';
			m += '<INPUT type=button value='+share.delall+' class=mainbutton onClick="delAll(this.form);">';
		m += 	'<span id="btnNew" style="visibility: hidden">';
		m += 	'<INPUT type=button value='+share.addnew+' class=mainbutton onClick="AddNewEntry();">';
		m += 	'</span>';
			
     m += '</TABLE>';
    	
  document.getElementById("List").innerHTML = m;
	
}

function EnList(f)
{
	
	if (f.dhcp_static_enable[1].checked == true )
	{
		f.block_error_ip[0].disabled = true;
		f.block_error_ip[1].disabled = true;
		f.block_no_mac[0].disabled = true;
		f.block_no_mac[1].disabled = true;
		
		
	}
	else 
	{
			f.block_error_ip[0].disabled = false;
		f.block_error_ip[1].disabled = false;
		f.block_no_mac[0].disabled = false;
		f.block_no_mac[1].disabled = false;
		
	}
}
function PopupBind()
{
	window.open('bind_table.asp',share.lanboundipmacipmacbindlist,
            'width=650,height=400,toolbar=no,status=no,scrollbars=no,resizable=no,menubar=no');
}
function popBind()
{
	if(window.bindwin && !window.bindwin.closed)
	{
		 window.bindwin.close();
	}
	bindwin = window.open('bind_table.asp',share.lanboundipmacipmacbind,
            'width=650,height=400,toolbar=no,status=no,scrollbars=yes,resizable=no,menubar=no');
}

function popInport()
{
		if(window.Inportwin && !window.Inportwin.closed)
	{
		 window.Inportwin.close();
	}
	Inportwin = window.open('import_table.asp',share.lanboundipmacipmacbind,
            'width=650,height=400,toolbar=no,status=no,scrollbars=yes,resizable=no,menubar=no');
}


function scanNetwork(f)
{
	f.submit_type.value = "LAN_DHCP_static";
	f.submit_button.value = "LAN_DHCP_static";
	f.change_action.value = "gozila_cgi";
	f.scan_network.disabled = true;
  f.submit();  
}


function searchUser(mac, ip1, ip2, content) 
{
		var f = document.frmSetup;
		var mt = document.getElementById("ipbind");
		
		if (mac == '' && ip1.value == '' && content.value == '' && ip2.value == '')
		{
			alert(share.lanboundipmacalerinputcondition);
			return;
		}
    for(var i=0; i<macList.length; i++ )
		{
			var s = macList[i].split(";");
	
			if(s.length >= 2)
			{
				if (mac != '' && macsCheck(mac,"MAC Address")) 
				{
					if (mac == s[1])
					{
						mt.selectedIndex = i;
						editMac(i);
						f.delSelButton.disabled  = false;
						return;
					}
				}
				if (IP1to254(ip1) && IP1to254(ip2))
				{
				  var tmpip = netip[0] + '.' + netip[1] + '.' + ip1.value + '.' + ip2.value;
					if (tmpip == s[0])
					{
						mt.selectedIndex = i;
						editMac(i);
						f.delSelButton.disabled  = false;
						return ;
					}
				}
				if (content.value != '' && s[2]!='undefined')
				{
					if (content.value == s[2])
					{
						mt.selectedIndex = i;
						editMac(i);
						f.delSelButton.disabled  = false;
						
						return;
					}
				}
				
			     
			
		}
	}
      
  
}


</SCRIPT>
</HEAD>
<BODY leftMargin=0 topMargin=0 MARGINHEIGHT=0 MARGINWIDTH=0 link=#000000 vlink=#000000 alink=#000000 onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=submit_type>

<input type=hidden name=ipmaclist1 value="">
<input type=hidden name=ipmaclist2 value="">
<input type=hidden name=ipmaclist3 value="">
<input type=hidden name=ipmaclist4 value="">
<input type=hidden name=ipmaclist5 value="">
<input type=hidden name=action value="Apply">		
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<TABLE cellSpacing=1 cellPadding=0 border=0 width=100%>
	<TR>
	<TD colspan=4 class=titleCell> <B><script type="text/javascript">Capture(share.lanboundipmacipmacaddrbound)</script></B>
			<TR class=textCell><TD width=150><script type="text/javascript">Capture(share.lanboundipmacipmacbound)</script> 
			<TD width=300 colspan=2 align=left><input type=radio name=dhcp_static_enable value=1 onclick=EnList(this.form)><script type="text/javascript">Capture(share.enable)</script>
										<input type=radio name=dhcp_static_enable value=0 onclick=EnList(this.form)><script type="text/javascript">Capture(share.disable)</script>
										<input type=radio name=dhcp_static_enable value=2 onclick=EnList(this.form)><script type="text/javascript">Capture(share.lanboundipmacboundauto)</script>
		
		<TR class=textCell>
			<TD width=150><script type="text/javascript">Capture(share.lanboundipmacboundedipmac)</script>
			<TD width=150><input type=radio name=block_error_ip checked value=0><script type="text/javascript">Capture(share.lanboundipmacallowmodifip)</script><TD width=300><input type=radio name=block_error_ip value=1><script type="text/javascript">Capture(share.lanboundipmacforbidmodifip)</script> 
	  <TR class=textCell>
			<TD width=150><script type="text/javascript">Capture(share.lanboundipmacnoboundipmac)</script>
			<TD width=150><input type=radio name=block_no_mac checked value=0><script type="text/javascript">Capture(share.lanboundipmacallowpass)</script><TD width=300><input type=radio name=block_no_mac value=1><script type="text/javascript">Capture(share.lanboundipmacforbidpass)</script>
	
	
<TR class=textCell>
					<TD width=600 style=color:#ff0000 colspan=3 ><script type="text/javascript">Capture(share.attention)</script>: <script type="text/javascript">Capture(share.lanboundipmacattentionmess)</script>.
					<TR class=textCell>
						<TD colspan=3>
					<HR>
			
</TABLE>
<!--------------------------------->

    	<TABLE width=600 cellSpacing=2 cellPadding=1 border=0>
<TR class=titleCell>
			<TD colspan=2> <B><script type="text/javascript">Capture(share.lanboundipmacipmacmanage)</script></b>
    </TR>
 
    <tr><td colspan=2 align=right>
    	<td><p>
    	  <input class=mainbutton type=button name=scan_network id="scannetwork" onclick=scanNetwork(this.form)>
    	  &nbsp;
    	      <input class=mainbutton type=button id="checknewip" onclick=popBind()>
    	  &nbsp;
    	      <input class=mainbutton type=button id="batchimport" onclick=popInport()>
    	      <script type="text/javascript">document.getElementById("scannetwork").value=share.lanboundipmacscannetwork;document.getElementById("checknewip").value=share.lanboundipmacchecknewip;document.getElementById("batchimport").value=share.lanboundipmacbatchimport</script>
  	  		</p>
    		<p>&nbsp;
        	</p>
    <tr>
    	<td width=120></td>
    	<td><script type="text/javascript">Capture(share.lanboundipmacstaticip)</script>
        <td><script>var tmpipstr = netip[0] + '.' + netip[1] + '.';
       			document.write(tmpipstr); </script>
      			<input name=ip1 type=text size=3 maxlength=3>.
        		<input name=ip2 type=text size=3 maxlength=3></td>
    
    <tr>
    	<td width=120>   
    	<td><script type="text/javascript">Capture(share.macaddress)</script>
     	<!--
     	<input name=mac type=text size=2 maxlength=2 onchange=macCheck41(this)>:
       	<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
       	<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
       	<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
       	<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>:
       	<input name=mac type=text size=2 maxlength=2 onchange=macCheck(this)>
       	-->
       	<td><input name=macaddr type=text size=20 maxlength=17>
       	</td>
    <tr>
    	<td width=120> 
        <td><script type="text/javascript">Capture(share.username)</script>
        <td><input type=input name=content maxlength=63 size=16>
    <tr><td width=120>
        <td><script type="text/javascript">Capture(share.enable)</script>
        <td><input type=checkbox name=enable>
    <tr>
        <td colspan=2 align=center>
        <td><input class=mainbutton type=button name=addEntry id="addtolist" onClick=addMac(this.form.macaddr.value,ip1,ip2,content,enable)>&nbsp;
      <input class=mainbutton type=button name=searchEntry id="searchfromlist" onClick=searchUser(this.form.macaddr.value,ip1,ip2,content);>
      <script type="text/javascript">document.getElementById("addtolist").value=share.addtolist;document.getElementById("searchfromlist").value=share.lanboundipmacsearchfromlist</script></td>
    </tr>

</TABLE>

<div id=List></div>

</td>
</tr>
<SCRIPT>

function refresh()
{
	location="LAN_DHCP_static.asp";
}

function DisplaySubmitLAN()
{
	var m = "<tr><td width=616><hr></td></tr><tr><td align=right nowarp>";
	
		var __ok_lan ='<INPUT class=mainbutton type=button  value='+share.sbuttonapply+' onclick=submitF(this.form)>&nbsp';
	var __reset_lan ='<INPUT class=mainbutton type=button  value='+share.sbuttoncancle+' onclick=refresh()>&nbsp';
	
	
		m +=__ok_lan+__reset_lan;

	
	m += '</td></tr>';

	document.write(m);
}
DisplaySubmitLAN(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script> 
</BODY></HTML>
