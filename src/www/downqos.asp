<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

var aRateKbitCheck=share.qosaRateKbitCheck;
var aLimitQosRate=share.qosaLimitQosRate;
var aLimitQosPrio=share.qosaLimitQosPrio;
var aLimitQosStream=share.qosaLimitQosStream;
var a_limit_sum_wan1_up         =share.qosdownminwanuploadbeyond;
var a_limit_sum_wan1_down       =share.qosdownminwandownloadbeyond;
var a_limit_sum_wan2_up         =share.qosdownminwan2uploadbeyond;
var a_limit_sum_wan2_down       =share.qosdownminwan2downloadbeyond;
var aRateEnd=share.qosdownsumbandw;
var aDuplicatedEntry=share.qosdownrangexist;
var a_rate_min_big_than_max=share.qosa_rate_min_big_than_max;
var a_min_rate=share.alerinputminbandwidth;
var a_max_rate=share.alerinputmaxbandwidth;
var mmm = share.messinvanum+"!";

<% runtime_var(); %>

var lan_ip="<% nvram_get("lan_ipaddr"); %>";
var netip=lan_ip.replace(/\.\d{1,3}$/,".");

function checkNetmask()
{
	var lan_netmask = "<% nvram_get("lan_netmask"); %>";
	var str = lan_netmask.split(".");
	if (str.length != 4)
	{
		alert(share.alerqosenablelansubnetmask)
		return false;							
	}						
	if (str[0] != 255 || str[1] != 255 || str[2] != 255 || str[3] != 0)
    {				
	    alert(share.alerqosenablelansubnetmask)
		return false;
	}
	return true;
}



function selectTimeRange(f)
{
    f = document.frmSetup;
	if (f.time_range[0].checked)
	{
		f.start_hour.disabled = true;
		f.start_min.disabled = true;
		f.stop_hour.disabled = true;
		f.stop_min.disabled = true;
	}
	else
	{
		f.start_hour.disabled = false;
		f.start_min.disabled = false;
		f.stop_hour.disabled = false;
		f.stop_min.disabled = false;
	}
}



function init()
{
 
}

</SCRIPT></head><body onLoad="init()">
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=direction value=0>
<input type=hidden name=downqos_settings value=''>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	<table width="100%" border="0" cellpadding="4" cellspacing="1">


<TR>
		<TD colspan=4 class=titleCell><B><script type="text/javascript">Capture(share.qosdowndownwidthmanage)</script></b>
	    <tr><td nowrap><script type="text/javascript">Capture(share.qosdowndownqoswidthsetup)</script> :<td>
	    					<input type="text" name=downqos_width value='2048'>Kbit/s
      <br><br>
		
            <tr>
            <td><script type="text/javascript">Capture(share.ipaddr)</script> :
                <td nowrap>
		<script>document.write(netip);</script>
                    <input type="text" name="ip_begin" maxlength="3" onFocus="this.select();" size="3" >
                <script type="text/javascript">Capture(share.to)</script>
                    <input type="text" name="ip_end" maxlength="3" onFocus="this.select();" size="3" >
	   
            <tr>
            <td nowrap><script type="text/javascript">Capture(share.qoscontrolmode)</script> :
            	
            <tr>
                <td>&nbsp;
                <td>
                    <input type=radio name=share checked><script type="text/javascript">Capture(share.qosavbandwidth)</script>
            <tr>
                <td>&nbsp;
                <td colSpan=2>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<script type="text/javascript">Capture(share.qosmaxbandwidth)</script>:<input name=Max_single size=5 maxlength=6>Kbit/s,<script type="text/javascript">Capture(share.qosminbandwidth)</script>:<input name=Min_single size=5 maxlength=6>Kbit/s

						<tr>
            <td> <script type="text/javascript">Capture(share.qostimerage)</script>:
            	 <td> <input type=radio name=time_range value=0 checked onclick=selectTimeRange(this.form)><script type="text/javascript">Capture(share.qosallday)</script>
            	 			<input type=radio name=time_range value=1 onclick=selectTimeRange(this.form)><script type="text/javascript">Capture(share.qosperiod)</script>
            	 		
           <tr>
           	<td> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
           			<td nowrap>
           				<select name=start_hour disabled=true>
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
           			<select name=start_min disabled=true>
           					<option value=0>00</option>
           					<option value=1>30</option>
           				<!--
           					<option value=2>10</option>
           					<option value=3>15</option>  
           					<option value=4>20</option>
           					<option value=5>25</option>
           					<option value=6>30</option>
           					<option value=7>35</option>
           					<option value=8>40</option>
           					<option value=9>45</option>
           					<option value=10>50</option>
           					<option value=11>55</option> -->			
           			</select><script type="text/javascript">Capture(share.to)</script>
           			<select name=stop_hour disabled=true>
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
           			<select name=stop_min disabled=true>
           					<option value=0>00</option>
           					<option value=1>30</option>
           				<!--
           					<option value=2>10</option>
           					<option value=3>15</option>  
           					<option value=4>20</option>
           					<option value=5>25</option>
           					<option value=6>30</option>
           					<option value=7>35</option>
           					<option value=8>40</option>
           					<option value=9>45</option>
           					<option value=10>50</option>
           					<option value=11 selected>55</option> -->			
           			</select>
            		
						<tr>
	    			<td><script type="text/javascript">Capture(share.qospriority)</script>:
						<td><input type=text name=priority size=3 maxlength=3 value=8>(<script type="text/javascript">Capture(share.qosprioritymess)</script>)
				
            <tr>
            <td><script type="text/javascript">Capture(share.enable)</script> :
                <td nowrap>
                    <input type="checkbox" name="enable" value="1">
					  
                <tr> 
                  <td>&nbsp;
                  <td align="right">
                      <input class=subbutton type="button" style="width:85" name="addEntry" id="downaddtolist" onClick="AddEntry();">
                      <script type="text/javascript">document.getElementById("downaddtolist").value=share.addtolist</script>
                  </td><td width="165">&nbsp;</td>
                </tr>
	 
</table>
<table border=0><tr><td colSpan=3><tr><td width=40><td width=550>
<div id=List></div>
</table>
</td>
</tr>
<SCRIPT>


var f = document.frmSetup;

var sum_width_up = 0;
var sum_width_down = 0;
var edit_enable = 0;
var edit_array = 0;
var max=100;
addCfg("downqos_width", "downqos_width", "<% nvram_get("downqos_width"); %>");
addCfg("down_wan", "downqos_width", "<% nvram_get("downqos_width"); %>");


addCfg("downqos_settings", "downqos_settings", "<% nvram_get("downqos_settings"); %>");

cfg2Form(f);
var up_wan = f.downqos_width.value;

var qos_string = f.downqos_settings.value;
//2:ip_begin
//254:ip_end
//1:protocol
//1:port_begin
//65535:port_end
//0:direction
//1:share width or single pc width special
//0:max width can use
//200:min width could use
//1:enable

var qos_array = qos_string.split(';');
qos_array.length --;

showList();

function checkNetmask()
{
	var lan_netmask = "<% nvram_get("lan_netmask"); %>";
	var str = lan_netmask.split(".");
	if (str.length != 4)
	{
		alert(share.alerqosenablelansubnetmask);
		return false;
	}
	if (str[0] != 255 || str[1] != 255 || str[2] != 255 || str[3] != 0)
	{
		alert(share.alerqosenablelansubnetmask);
		return false;
	}
	return true;
}

function selectTimeRange(f)
{
    f = document.frmSetup;
	if (f.time_range[0].checked)
	{
		f.start_hour.disabled = true;
		f.start_min.disabled = true;
		f.stop_hour.disabled = true;
		f.stop_min.disabled = true;
	}
	else
	{
		f.start_hour.disabled = false;
		f.start_min.disabled = false;
		f.stop_hour.disabled = false;
		f.stop_min.disabled = false;
	}
}

function reset_value()
{
    f = document.frmSetup;
	f.ip_begin.value = "";
	f.ip_end.value = "";
	f.Max_single.value = "";
	f.Min_single.value = "";
	
	f.enable.checked = false;
	f.priority.value = 8;
}
function AddEntry()
{
		var dd;
		var timerange = 0;
		var maxentry = 50;
		f = document.frmSetup;

		if (!checkNetmask())
			return;
		if (qos_array.length > 50)
		{
			alert(share.alerequipmentsupportadd50rules+"!");
			return;
		}
		
		if (f.ip_begin.value == '')
		{
			alert(share.aleriprangenotnull);
			return;
		}
		if (f.ip_end.value == '')
		{
			alert(share.aleriprangenotnull);
			return;
		}
		if (!validNumCheck(f.Min_single, mmm))
			return;
		if (!validNumCheck(f.Max_single, mmm))
			return;
		if (!validNumCheck(f.ip_begin, mmm))
			return;
		if (!validNumCheck(f.ip_end, mmm))
			return;
		
		
		if (!validNumCheck(f.priority, mmm))
			return;
		
		dd = parseInt(f.priority.value, 10);	
		if (dd < 1 || dd > 8)
		{
			alert(share.alerpriorityvaluerangewrong);
			return;
		}	
		dd = parseInt(f.ip_begin.value, 10);
		if (dd < 1 || dd > 254)
		{
			alert(share.alersourceipinval);
			f.ip_begin.value = "";
			return;
		}
		dd = parseInt(f.ip_end.value, 10);
		if (dd < 1 || dd > 254)
		{
			alert(share.alersourceipinval);
			f.ip_end.value = "";
			return;
		}
		timerange = 0;
		if (f.time_range[0].checked)
			timerange = 0;
		else
			timerange = 1;
		
		if (timerange == 1)
		{	
			if (Number(f.stop_hour.value) < Number(f.start_hour.value))
			{
				alert(share.alerstarttgreaterthanstopt);
				return;
			}
			if (Number(f.stop_hour.value) == Number(f.start_hour.value))
			{
				if (Number(f.stop_min.value) < Number(f.start_min.value))
				{
					alert(share.alerstarttgreaterthanstopt);
					return;
				}
			}
		}
		
		is_share = 0;
		if(f.Min_single.value == '') {alert(share.alerinputminbandwidth);return;}
		if(f.Max_single.value == '') {alert(share.alerinputmaxbandwidth);return;}
		var minratevalue = f.Min_single.value;
		var maxratevalue = f.Max_single.value;

		var start = Number(f.ip_begin.value);
		var end = Number(f.ip_end.value);
		var wan_width = Number(f.downqos_width.value);
		
		
		if (start > end)
		{
			alert(share.alerstartipgreaterthanendip);
			return;
		}
		
		
		if (Number(minratevalue) > Number(maxratevalue))
		{
			alert(a_rate_min_big_than_max);
			return;
		}
	
		if (maxratevalue > wan_width)
		{
			alert(share.alermaxbandwidthgreaterthansum);
			return;
		}
	var wan_min_total_width = 0;
	var wan_max_total_width = 0;
	
	for (i=0;i<qos_array.length;i++)
	{
			if (edit_enable == 1 && edit_array == i)
				continue;
			if (qos_array[i]=='') continue;
	    var svalue=qos_array[i].split(',');
			
		
			wan_min_total_width += Number(svalue[7]) * (Number(svalue[1]) - Number(svalue[0]) + 1);
			wan_max_total_width += Number(svalue[8]) * (Number(svalue[1]) - Number(svalue[0]) + 1);
			
	}	
	end += 1;
	wan_min_total_width += Number(minratevalue) * (end - start);
	wan_max_total_width += Number(maxratevalue) * (end - start);

/*
	if (wan_min_total_width > wan_width)
	{
		alert("WAN 最小带宽超过总带宽!");
		return;
	}
*/
/*
	if (wan_max_total_width > wan_width)
	{
		alert("WAN 最大带宽超过总带宽!");
		return;
	}
*/
	
if (edit_enable == 0)
{
	qos_array.length ++ ;

	qos_array[qos_array.length-1] = f.ip_begin.value + ',' + f.ip_end.value + ',' 
					+ f.direction.value + ','
					+ is_share + ',' + minratevalue + ','
					+ maxratevalue + ',' 
					+ timerange + ',' 
					+ f.start_hour.value + ',' + f.start_min.value + ','
					+ f.stop_hour.value + ',' + f.stop_min.value + ','
					+ f.priority.value + ',' + (f.enable.checked?1:0);
}
else
{
	qos_array[edit_array] = f.ip_begin.value + ',' + f.ip_end.value + ',' 
					+ f.direction.value + ','
					+ is_share + ',' + minratevalue + ','
					+ maxratevalue + ',' 
					+ timerange + ',' 
					+ f.start_hour.value + ',' + f.start_min.value + ','
					+ f.stop_hour.value + ',' + f.stop_min.value + ','
					+ f.priority.value + ',' + (f.enable.checked?1:0);
}		 
	showList();
	edit_enable = 0;
	edit_array = 0;
	f.addEntry.value = share.addtolist;
	reset_value();
}

function EditDownQos(i)
{
	
	  var svalue=qos_array[i].split(',');
	  f = document.frmSetup;
		f.ip_begin.value = svalue[0];
		f.ip_end.value = svalue[1];
		f.Max_single.value = svalue[5];
		f.Min_single.value = svalue[4];
		addCfg("time_range", "timrage", svalue[6]);
		if (svalue[6] == '0')
		{
			f.start_hour.disabled = true;
		f.start_min.disabled = true;
		f.stop_hour.disabled = true;
		f.stop_min.disabled = true;
	}
	else
	{
		f.start_hour.disabled = false;
		f.start_min.disabled = false;
		f.stop_hour.disabled = false;
		f.stop_min.disabled = false;
		addCfg("start_hour", "starthour", svalue[7]);
		addCfg("start_min", "startmin", svalue[8]);
		addCfg("stop_hour", "stophour", svalue[9]);
		addCfg("stop_min", "stopmin", svalue[10]);
	}
	f.priority.value = svalue[11];
	if (svalue[12] == '0')
		f.enable.checked = false;
	else
		f.enable.checked = true;
		
	cfg2Form(f);
	edit_enable = 1;
	edit_array = i;
}

function ChangeTable(t)
{
	f = document.frmSetup;

	EditDownQos(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	document.getElementById("delsel").disabled = false;
}
function delSelected(t)
{
	var f = document.frmSetup;
	var ii = document.getElementById("downq").selectedIndex;//t.options[t.selectedIndex].value;
	qos_array[ii] = '';
	f.addEntry.value=share.addtolist;
	reset_value();
	showList();
}
function delAll(t)
{
	f = document.frmSetup;
	qos_array.length = 0;
	showList();
	f.addEntry.value=share.addtolist;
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
	var f = document.frmSetup;
	var m = '';
	 m = '<table width=513 border="0" cellpadding="2" cellspacing="2">';

	m += '<tr><td align=right><select multiple id=downq name=upqos_t size=9 onchange=ChangeTable(this) style=\"width:100%;\">';

	
  
	for (var i=0;i<qos_array.length;i++)
	{
		if (qos_array[i]=='') continue;
		
	  var svalue=qos_array[i].split(',');

			m+='<option value=' + i + '>';
		  m+= netip + svalue[0] + '~' + svalue[1] + ' => ';
		  //m += (svalue[2]=='0'?"上传":"下载")+ ' => ';
		 // m += (svalue[3]=='0'?"单机":"共享")+ ' => ';
			m += svalue[4] + "Kbit/s"+ ' => ';
			m+= svalue[5] + "Kbit/s"+ ' => ';
			if (svalue[6] == '0')
		{
			m+=share.qosallday+ ' => ';
			
		}
		else
		{
			m+= f.start_hour.options[svalue[7] - 0].text + ':' + f.start_min.options[svalue[8] - 0].text + ' => ';;
			m+= f.stop_hour.options[svalue[9] - 0].text + ':' + f.stop_min.options[svalue[10] - 0].text + ' => ';;
		}
		m+= svalue[11]+ ' => ';
		m+= (svalue[12]=='0'?share.disable:share.enable);
			m += '</option>';
		
	}
	
	m += '</select>';

	m += '<tr><td align=right><INPUT class=mainbutton name=delSelButton type=button id=delsel value='+share.delselect+' disabled onClick=delSelected(this.form)>';
	m += '<INPUT class=mainbutton type=button value='+share.delall+' onClick=delAll(this.form)>';
	m += '<span id="btnNew" style="visibility: hidden">';
	m += '<INPUT type=button class=mainbutton value='+share.addnew+' onClick=AddNewEntry()>';
  m += '</span>';

	m += '</table>';
	
	document.getElementById("List").innerHTML = m;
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
	if (!validNumCheck(f.downqos_width, mmm))
		return;
	var wan_width = Number(f.downqos_width.value);
	if (wan_width > 102400)
	{
		alert(share.alerdownbandwidthinval);
		return;
	}
	tidy(qos_array);
	f.downqos_settings.value='';
	for(var i=0; i<qos_array.length; i++)
	{
		f.downqos_settings.value += qos_array[i] + ';' ;
	}
	
	f.submit_button.value = "downqos";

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
