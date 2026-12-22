<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

var edit_enable = 0;
var edit_array = 0;

<% runtime_var(); %>

function selectProtocol(f)
{
	f = document.frmSetup;
	var d = Number(f.protocol.value);
	
	switch (d)
	{
		case 4:
			f.port_begin.disabled = true;
			f.port_end.disabled = true;
			f.portselect.disabled = true;
		
			f.bk_qq.disabled = true;
			f.bk_msn.disabled = true;
			f.port_range[0].disabled = true;
			f.port_range[1].disabled = true;	
			break;
	 default:
	 		f.port_begin.disabled = false;
			f.port_end.disabled = false;
			f.portselect.disabled = false;
		
			f.bk_qq.disabled = false;
			f.bk_msn.disabled = false;
			f.port_range[0].disabled = false;
			f.port_range[1].disabled = false;
	 		break;
	}
}

function selectPort(f)
{
	f = document.frmSetup;
	var d = Number(f.portselect.value);
	
	switch (d)
	{
		case 0:
			f.port_begin.value=1;
			f.port_end.value=65535;
			break;
		case 1:
			f.port_begin.value=21;
			f.port_end.value=21;
			break;
		case 2:
			f.port_begin.value=23;
			f.port_end.value=23;
			break;
		case 3:
			f.port_begin.value=80;
			f.port_end.value=80;
			break;
		case 4:
			f.port_begin.value=25;
			f.port_end.value=25;
			break;
		case 5:
			f.port_begin.value=110;
			f.port_end.value=110;
			break;
		case 6:
			f.port_begin.value=443;
			f.port_end.value=443;
			break;
		case 7:
			f.port_begin.value=53;
			f.port_end.value=53;
			break;
		
	}	
}

function PortRange(f)
{
    f = document.frmSetup;
	if (f.port_range[0].checked)
	{
			f.port_begin.disabled = false;
			f.port_end.disabled = false;
			f.portselect.disabled = false;
		
			f.bk_qq.disabled = true;
			f.bk_msn.disabled = true;	
	}
	else
	{
			f.port_begin.disabled = true;
			f.port_end.disabled = true;
			f.portselect.disabled = true;
		
			f.bk_qq.disabled = false;
			f.bk_msn.disabled = false;	
	}
		
}



function init(f)
{
   	//f.delSelButton.disabled = true;  
}

</script>


</head>
<body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=direction value=0>
<input type=hidden name=access_settings value=''>
<input type=hidden name=sip_begin value=''>
<input type=hidden name=sip_end value=''>


<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr><td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell  ><B><script type="text/javascript">Capture(share.aclaccessaccontr)</script></B>

<tr><td width=80><script type="text/javascript">Capture(share.enable)</script> :
	<td colspan=2><input type="checkbox" name="enable" value="0">
<tr><td><script type="text/javascript">Capture(share.aclaccesssourceip)</script> :
    <td nowrap>
		<script>
			var tmpsubip = netip[0] + '.' + netip[1] + '.';
			document.write(tmpsubip);
		</script>
   		<input type="text" name="sip_s1" maxlength="3" onFocus="this.select();" size="3" >.
    	<input type="text" name="sip_s2" maxlength="3" onFocus="this.select();" size="3" >
                   
    	~
    	<input type="text" name="sip_e1" maxlength="3" onFocus="this.select();" size="3" >.
    	<input type="text" name="sip_e2" maxlength="3" onFocus="this.select();" size="3" >
                    
<tr><td><script type="text/javascript">Capture(share.distip)</script> :
    <td nowrap>
        <input type="text" name="dip_begin" maxlength="16" onFocus="this.select();" size="16" >
        <select name="dip_end">
          	<option value="/24">/24</option>
          	<option value="/16">/16</option>
          	<option value="/8">/8</option>
          	<option value="/25">/25</option>
          	<option value="/26">/26</option>
          	<option value="/27">/27</option>
          	<option value="/28">/28</option>
          	<option value="/29">/29</option>
          	<option value="/30">/30</option>
          	<option value="/31">/31</option>
          	<option value="/32">/32</option>
        </select>(<script type="text/javascript">Capture(share.aclaccessdistipmess)</script>)
        <!--
        /
        <input type="text" name="dip_end" maxlength="2" onFocus="this.select();" size="3" > -->
<tr><td ><script type="text/javascript">Capture(share.proto)</script> :
	<td nowrap>
		<select name="protocol" onchange=selectProtocol(document.frmSetup)>
			<option value=1>TCP</option>
			<option value=2>UDP</option>
			<option value=3>TCP/UDP</option>
			<option value=4>ICMP</option>
			<option value=5>ALL</option>
		</select>
<tr><td ><script type="text/javascript">Capture(share.distport)</script> :
    <td><input type=radio name=port_range checked value=0 onclick=PortRange(document.frmSetup)> <script type="text/javascript">Capture(share.aclaccessportrange)</script>
<tr><td> &nbsp;
    <td nowrap>&nbsp;&nbsp;&nbsp;&nbsp; 
    	<input type="text" name="port_begin" size=6 maxlength=8 value=''>~
		<input type="text" name="port_end" size=6 maxlength=8 value=''> 
		<select name=portselect onchange=selectPort(document.frmSetup) maxlength=8>
			<option value=11><script type="text/javascript">Capture(share.aclaccesstochoose)</script></option>
			<option value=0><script type="text/javascript">Capture(share.aclaccessallport)</script>(1~65535)</option>
			<option value=1>FTP(port: 21~21)</option>
			<option value=2>TELNET(port: 23~23)</option>
			<option value=3>WEB(port: 80~80)</option>
			<option value=4>Email SMTP(port: 25~25)</option>
			<option value=5>Email POP3(port: 110~110)</option>
			<option value=6>HTTPS(port: 443~443)</option>
			<option value=7>DNS(port: 53 ~ 53)</option>
		</select>
<tr><td>&nbsp;
    <td><input type=radio name=port_range value=1 onclick=PortRange(document.frmSetup)><script type="text/javascript">Capture(share.aclaccessspecialapplication)</script>
<tr><td>&nbsp;
    <td nowrap>&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox name=bk_qq value=0 disabled=true>QQ <input type=checkbox name=bk_msn value=1 disabled=true>MSN
<tr><td><script type="text/javascript">Capture(share.aclaccessday)</script>:
    <td><input type=radio name=day value=0 checked ><script type="text/javascript">Capture(share.aclaccesseveryday)</script>
        <input type=radio name=day value=1><script type="text/javascript">Capture(share.aclaccessworkdayandmess)</script>
<tr><td> <script type="text/javascript">Capture(share.aclaccesstime)</script>:
    <td nowrap>
        <select name=start_hour>
           	<option value=0>00</option>
           	<option value=1>01</option>
           	<option value=2>02</option>
           	<option value=3>03</option>
           	<option value=4>04</option>
           	<option value=5>05</option>
           	<option value=6>06</option>
           	<option value=7>07</option>
           	<option value=8>08</option>
           	<option value=9>09</option>
           	<option value=10>10</option>
           	<option value=11>11</option>
           	<option value=12>12</option>
           	<option value=13>13</option>
           	<option value=14>14</option>
           	<option value=15>15</option>
           	<option value=16>16</option>
           	<option value=17>17</option>
           	<option value=18>18</option>
           	<option value=19>19</option>
           	<option value=20>20</option>
           	<option value=21>21</option>
           	<option value=22>22</option>
           	<option value=23>23</option>	
         </select> :
         <select name=start_min>
           	<option value=0>00</option>
           	<option value=1>05</option>
           	<option value=2>10</option>
           	<option value=3>15</option>  
           	<option value=4>20</option>
           	<option value=5>25</option>
           	<option value=6>30</option>
           	<option value=7>35</option>
           	<option value=8>40</option>
           	<option value=9>45</option>
           	<option value=10>50</option>
           	<option value=11>55</option>			
         </select><script type="text/javascript">Capture(share.to)</script>
         <select name=stop_hour>
           	<option value=0>00</option>
           	<option value=1>01</option>
           	<option value=2>02</option>
           	<option value=3>03</option>
           	<option value=4>04</option>
           	<option value=5>05</option>
           	<option value=6>06</option>
           	<option value=7>07</option>
           	<option value=8>08</option>
           	<option value=9>09</option>
           	<option value=10>10</option>
           	<option value=11>11</option>
           	<option value=12>12</option>
           	<option value=13>13</option>
           	<option value=14>14</option>
           	<option value=15>15</option>
           	<option value=16>16</option>
           	<option value=17>17</option>
           	<option value=18>18</option>
           	<option value=19>19</option>
           	<option value=20>20</option>
           	<option value=21>21</option>
           	<option value=22>22</option>
           	<option value=23 selected>23</option>	
         </select> :
         <select name=stop_min>
           	<option value=0>00</option>
           	<option value=1>05</option>
           	<option value=2>10</option>
           	<option value=3>15</option>  
           	<option value=4>20</option>
           	<option value=5>25</option>
           	<option value=6>30</option>
           	<option value=7>35</option>
           	<option value=8>40</option>
           	<option value=9>45</option>
           	<option value=10>50</option>
           	<option value=11 selected>55</option>			
         </select>
     <!--
     <td><input type=text name=start_hour value="" size=3 maxlength=2>:<input type=text name=start_min value="" size=3 maxlength=2>~
         <input type=text name=stop_hour value="" size=3 maxlength=2>:<input type=text name=stop_min value="" size=3 maxlength=2>
      -->
<tr><td><script type="text/javascript">Capture(share.aclaccessstoporpass)</script>:
	<td nowrap>
		<select name=operation>
			<option value=1><script type="text/javascript">Capture(share.aclaccessstopp)</script></option>
			<option value=2><script type="text/javascript">Capture(share.aclaccesspass)</script></option>
		</select>
<tr><td>&nbsp;
    <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    	<input  class=mainbutton  type="button" name="addEntry" id="addtolist1" onClick="AddEntry();"><script type="text/javascript">document.getElementById("addtolist1").value=share.addtolist</script>
    </td>
</tr> 

</TABLE>
<table border=0><tr><td colSpan=3><tr><td width=28><td width=550>
<div id=List></div>
</table>
</td>
</tr>
<SCRIPT>
DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script> 

<script language=JavaScript>
function reset_value()
{
    f = document.frmSetup;
	f.sip_begin.value = "";
	f.sip_end.value = "";
	f.sip_s1.value = "";
	f.sip_s2.value = "";
	f.sip_e1.value = "";
	f.sip_e2.value = "";
	
	f.dip_begin.value = "";
	f.port_begin.value="";
	f.port_end.value="";
	
	//f.dip_end.value = "";
	//f.protocol.options[0].text = "TCP";
	f.bk_qq.checked = false;
	f.bk_msn.checked = false;
	f.enable.checked = false;
	
	
}
</script>

<script language=JavaScript>


var f = document.frmSetup;


var max=100;


addCfg("access_settings", "access_settings", "<% nvram_get("access_settings"); %>");

cfg2Form(f);

//access_string="12,23,222.222.222.222,32,1,0,1000,2000,0,0,01,11,12,3,1";
var settings = f.access_settings.value;

var access_array = settings.split(';');
//access_array.length --;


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
	var i=document.getElementById("acce").selectedIndex;
	DelEntry(i);	
	f.addEntry.value=share.addtolist;
	reset_value();
	document.getElementById("delsel").disabled = true;
}
function delAll(t)
{
	access_array.length = 0;
	f = document.frmSetup;

	f.addEntry.value=share.addtolist;
	showList();
	//f.delSelButton.disabled = false;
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

showList();
function showList()
{
			var i;
			
        var m='<table width="100%" border="0" cellpadding="1" cellspacing="2">';

	m+='<tr><select multiple id=acce name=access_t size=9 onchange=ChangeTable(this) style=\"width:98%;\">';

	for (i=0;i<access_array.length;i++)
	{
		if (access_array[i]=='') continue;
	
	  	var svalue=access_array[i].split(',');
	  
		var srcip_start = svalue[0].split(".");
		var srcip_end = svalue[1].split(".");
					      
		m+='<option value=' + i + '>';
		m+=srcip_start[2] + '.' + srcip_start[3] + '~' + srcip_end[2] + '.' + srcip_end[3]; 
		if (svalue[2] == '')
			m+=' => All';
		else
			m+=' =>' + svalue[2] + svalue[3];
			
		m+=' => ' + f.protocol.options[svalue[4] - 1].text;
		if (svalue[5] == '0') //port range
		{
			m += ' => ' + svalue[6] + '~' + svalue[7] + '('+share.port+')';
		}
		else //special app
		{
			
			if (svalue[8] == '1')
				m +=  " MSN";
			else if (svalue[8] == '2')
			  m +=  " QQ";
			else if (svalue[8] == '3')
			 m +=  " QQ,MSN"; 
			else
				m += '<td nowrap>' + "";
			
			m += '('+share.aclaccessapplication+')';
		}
		
		if (svalue[9] == '0')
			m += ' => ' + share.aclaccesseveryday;
		else
		  m += ' => ' + share.aclaccessworkday;
		
		m+=f.start_hour.options[svalue[10] - 0].text + ':' + f.start_min.options[svalue[11] - 0].text;
		m+='~' + f.stop_hour.options[svalue[12] - 0].text + ':' + f.stop_min.options[svalue[13] - 0].text;	
		m+=' => ' + f.operation.options[svalue[14] - 1].text;
 
		m+=' => ' + (svalue[15] == '0'?share.notenable:share.enable) ; 

		m+='</option>';
	}
	m+='</select>';

	m+='<tr><td align=center><INPUT name=delSelButton type=button class=mainbutton id=delsel value='+share.delselect+' disabled onClick=delSelected(this.form) >';	
	m+='<INPUT  type=button value='+share.delall+' class=mainbutton  align="left" onClick=delAll(this.form) >';	
	m+= '<span id="btnNew" style="visibility: hidden">';
	m+='<INPUT  type=button value='+share.addnew+' class=mainbutton  onClick=AddNewEntry() >';	
	m+= ' </span>';
	m+='</table>'
	document.getElementById("List").innerHTML = m;
}

function DelEntry(index)
{
	access_array[index]='';
	showList();
}
function EditEntry(index)
{
	//alert(access_array[index]);

	var editstr = access_array[index].split(",");
	var srcipsstr = editstr[0].split(".");
	var srcipestr = editstr[1].split(".");
	f = document.frmSetup;
	
	f.sip_s1.value = srcipsstr[2];
	f.sip_s2.value = srcipsstr[3];
	f.sip_e1.value = srcipestr[2];
	f.sip_e2.value = srcipestr[3];
	f.dip_begin.value = editstr[2];
	addCfg("dip_end", "dip_end", editstr[3]);
	addCfg("protocol", "pro", editstr[4]);
	addCfg("port_range", "range", editstr[5]);
	if (editstr[5] == '0')
	{
		addCfg("port_begin", "begin", editstr[6]);
		addCfg("port_end", "end", editstr[7]);
		f.port_begin.disabled = false;
		f.port_end.disabled = false;
		f.portselect.disabled = false;
		
		f.bk_qq.disabled = true;
		f.bk_msn.disabled = true;	
		
	}
	else
	{
		var dd = Number(editstr[8]);
		if (dd == 1)
		{
		 addCfg("bk_msn", "msn", 1);
		 addCfg("bk_qq", "qq", 0);
		}
		if (dd == 2)
		{
		 addCfg("bk_msn", "msn", 0);
		 addCfg("bk_qq", "qq", 1);
		}
		if (dd == 3)
		{
		 addCfg("bk_msn", "msn", 1);
		 addCfg("bk_qq", "qq", 1);
		}
		f.port_begin.disabled = true;
			f.port_end.disabled = true;
			f.portselect.disabled = true;
		
			f.bk_qq.disabled = false;
			f.bk_msn.disabled = false;	
	}
	addCfg("day", "day", editstr[9]);
	addCfg("start_hour", "start hour", editstr[10]);
	addCfg("start_min", "start min", editstr[11]);
	addCfg("stop_hour", "stop hour", editstr[12]);
	addCfg("stop_min", "stop min", editstr[13]);
	addCfg("operation", "operation", editstr[14]);
	//alert(editstr[15]);
	addCfg("enable", "enable", editstr[15]);
	
	cfg2Form(f);
	edit_enable = 1;
	edit_array = index;
}
function AddEntry()
{
		var sp = 0;
		var port_range = 0;
		var port_string;
		var day = 0;
		var o_e = 0;
		var mmm = share.messinvanum+"!";
		var dd = 0;
		f = document.frmSetup;
		
		var maxentry = 50;
		if (access_array.length > 50)
		{
			alert(share.alerequipmentsupportadd50rules+"!");
			return;
		}
		if (f.sip_s1.value == '' || f.sip_s2.value == '' || f.sip_e1.value == '' || f.sip_e2.value == '')
		{
			alert(share.aclaccessalersourceipragcanntnull+"!");
			return;
		}
		f.sip_begin.value = netip[0] + "." + netip[1] + "." + f.sip_s1.value + "." + f.sip_s2.value;
		f.sip_end.value = netip[0] + "." + netip[1] + "." + f.sip_e1.value + "." + f.sip_e2.value;
		if (f.sip_begin.value == '' || f.sip_end.value == '')
		{
			alert(share.aclaccessalersourceipragcanntnull+"!");
			return;
		}
	
		if (!verifyIP2(f.sip_begin,' '+share.startip)) 
			return ;
		
	if (!verifyIP2(f.sip_end,' '+share.endip)) 
			return ;
		if (!checkLansubnet(lan_ip, lan_netmask, f.sip_begin.value))
		{
			alert(share.alersourceipandlan+"!");
			return;
		}
		if (!checkLansubnet(lan_ip, lan_netmask, f.sip_end.value))
		{
			alert(share.alersourceipandlan+"!");
			return;
		}
		dd = parseInt(f.port_begin.value, 10);
		if (dd < 1 || dd > 65535)
		{
			alert(share.aclaccessalerportnuminv+"!");
			f.port_begin.value = "";
			return;
		}
		dd = parseInt(f.port_end.value, 10);
		if (dd < 1 || dd > 65535)
		{
			alert(share.aclaccessalerportnuminv+"!");
			f.port_end.value = "";
			return;
		}
		if (!validNumCheck(f.port_begin, mmm))
			return;
	
		if (!validNumCheck(f.port_end, mmm))
			return;
			
		
		
		if (f.dip_begin.value != '')
		{
			if (!verifyIP2(f.dip_begin,' '+share.ipaddrnospace)) 
					return ;
		}
	if (Number(f.protocol.value) != 4)
	{
		if (f.port_range[0].checked)
		{
			if (f.port_begin.value == '' || f.port_end.value == '')
			{
				alert(share.aclaccessalerinputportrange+"!");
				return;
			}
			if (Number(f.port_begin.value) > Number(f.port_end.value))
			{
				alert(share.aclaccessalerstartportgreaterthanendport+"!");
				return;
			}
		}
	}
		if (Number(f.stop_hour.value) < Number(f.start_hour.value))
		{
			alert(share.alerstarttgreaterthanstopt+"!");
			return;
		}
		if (Number(f.stop_hour.value) == Number(f.start_hour.value))
		{
			if (Number(f.stop_min.value) < Number(f.start_min.value))
			{
				alert(share.alerstarttgreaterthanstopt+"!");
				return;
			}
		}
		if (f.enable.checked)
			o_e = 1;
		else
			o_e = 0;
		
			
		if (f.day[0].checked)
			day = 0;
		else
			day = 1;
		if (f.port_range[0].checked)
			port_range = 0;
		else
		  port_range = 1;
		  
		if (port_range == 1)
		{
			sp = '0';
			if (f.bk_qq.checked)
			{
				if (Number(f.protocol.value) != 3)
				{
					alert(share.aclaccessalerqqtcpudp+"!");
					return;
				}
				if (f.dip_begin.value != '')
				{
						alert(share.aclaccessalerqqip+"!");
						return;
				}
				sp = '2';
			}
			if (f.bk_msn.checked)
			{
				var flag = 0;
				if (Number(f.protocol.value) == 1)
					flag = 1;
				if (Number(f.protocol.value) == 3)
					flag = 1;
				if (flag == 0)
				{
					alert(share.aclaccessalermsntcp+"!");
					return;
				}
				if (f.dip_begin.value != '')
				{
						alert(share.aclaccessalermsnip+"!");
						return;
				}
				sp = '1';
			}
			if (f.bk_qq.checked && f.bk_msn.checked)
				sp = '3';
			if (sp == '0')
			{
				alert(share.aclaccessaleronespea+"!");
				return;
			}
		}
	if(access_array[access_array.length - 1]!='' && edit_enable == 0)
			access_array.length++;
if (edit_enable == 0)
{
	access_array[access_array.length-1] = f.sip_begin.value + ',' + f.sip_end.value + ',' 
					+ f.dip_begin.value + ',' + f.dip_end.value + ','
					+ f.protocol.value + ','
					+ port_range + ','
					+ f.port_begin.value + ','
					+ f.port_end.value + ','		
					+ sp + ','
					+ day + ','
					+ f.start_hour.value + ',' + f.start_min.value + ','
					+ f.stop_hour.value + ',' + f.stop_min.value + ','
					+ f.operation.value + ',' + o_e;
}
else if (edit_enable == 1)
{
	access_array[edit_array] = f.sip_begin.value + ',' + f.sip_end.value + ',' 
					+ f.dip_begin.value + ',' + f.dip_end.value + ','
					+ f.protocol.value + ','
					+ port_range + ','
					+ f.port_begin.value + ','
					+ f.port_end.value + ','		
					+ sp + ','
					+ day + ','
					+ f.start_hour.value + ',' + f.start_min.value + ','
					+ f.stop_hour.value + ',' + f.stop_min.value + ','
					+ f.operation.value + ',' + o_e;
}
	//alert(access_array[access_array.length-1]);

	edit_enable = 0;
	edit_array = 0;
	f.addEntry.value=share.addtolist;
	document.getElementById("delsel").disabled = true;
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
	tidy(access_array);
	f.access_settings.value='';
	for(var i=0; i<access_array.length; i++)
	{
		f.access_settings.value += access_array[i] + ';' ;
	}
	f.submit_button.value = "access";

	f.action.value = "Apply";

  f.submit();
}
</script>

</BODY></HTML>
