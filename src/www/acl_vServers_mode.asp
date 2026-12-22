<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>
addCfg("pasv_ftp_enable", "pasvFtpEn", <% nvram_get("pasv_ftp_enable"); %> );
addCfg("pasv_ftp_port", "pasvFtpPort", <% nvram_get("pasv_ftp_port"); %> );

var pasvipaddr = "<% nvram_get("pasv_ftp_ipaddr"); %>";
var pasvipstr = pasvipaddr.split(".");

<% port_forward_list(""); %>
var LANIP="<% nvram_get("lan_ipaddr"); %>";
var LANNETMASK = "<% nvram_get("lan_netmask"); %>";

var edit_enable = 0;
var	edit_array = 0;

var max=50;

<% runtime_var(); %>

function init(f)
{
	var en=<% nvram_get("pasv_ftp_enable"); %>;

	
	if ( en == 0 )
	{
		f.pasv_ftp_port.disabled=true;
		f.pasv_ip1.disabled=true;
		f.pasv_ip2.disabled=true;
		if (pasvipstr[2] && pasvipstr[3])
		{
			f.pasv_ip1.value = pasvipstr[2];
			f.pasv_ip2.value = pasvipstr[3];
		}
	}
	else
	{
		f.pasv_ftp_port.disabled=false;
		f.pasv_ip1.disabled=false;
		f.pasv_ip2.disabled=false;
		if (pasvipstr[2] && pasvipstr[3])
		{
			f.pasv_ip1.value = pasvipstr[2];
			f.pasv_ip2.value = pasvipstr[3];
		}
	}
	cfg2Form(f);
	showList();

}



function adjustVserver()
{
	var k=0;
	
	for(var i=1; i<=max; i++ )
	{
	
		var uf=getCfg("clientList"+i);
		var t=uf.split(";");
		if (t.length>=6)
		{
			if (t[2]=='' || t[3]=='' || t[4]=='' || t[5]=='' ) 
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
	var m;

	//form2Cfg(f);

	var val;
	
	d =parseInt(f.pasv_ftp_port.value, 10);
	if ( !(d<65536 && d>0) &&  f.pasv_ftp_enable[1].checked==true  )
	{
		alert(share.sysservserversalerinvalftpport);
		f.pasv_ftp_port.value = f.pasv_ftp_port.defaultValue;
		return;
	}
	if (f.pasv_ftp_enable[1].checked == true)
	{
		f.pasv_ftp_ipaddr.value = netip[0] + '.' + netip[1] + '.' + f.pasv_ip1.value + '.' + f.pasv_ip2.value;
		if (!verifyIP2(f.pasv_ftp_ipaddr,share.ipaddrnospace)) 
				return ;
		if (!checkLansubnet(LANIP, LANNETMASK, f.pasv_ftp_ipaddr.value))
		{
			alert(share.sysservserversalervliplan);
			return;
		}
	}
	if ( val >=1 && val <= max )
	{
		setCfg("clientList"+val,"");
		adjustVserver();
	}
	f.port_forward_list.value = "";
	
  for (var i = 1; i <= max; i++)
  {
  	var uf = getCfg("clientList"+i);
  	if (uf == "")
  		continue;
  	if (f.port_forward_list.value != "")
  		f.port_forward_list.value += "#";
  	f.port_forward_list.value += uf;
  }  	
	
	f.submit_button.value = "acl_vServers_mode";

	f.action.value = "Apply";

  f.submit();
	
}


function selectService(f)
{
    d = parseInt(f.Services.value, 10);
  switch ( d )
    {
    	case 2:
    		f.ServiceName.value = "FTP";
		f.SPS1.value = "21";
		f.SPE1.value = "21";
		f.SPS2.value = "21";
		f.SPE2.value = "21";
		
		break;
	case 3:
		f.ServiceName.value = "ISAKMP";
		f.SPS1.value = "500";
		f.SPE1.value = "500";
		f.SPS2.value = "500";
		f.SPE2.value = "500";
		
		break;
	case 4:
		f.ServiceName.value = "POP3";
		f.SPS1.value = "110";
		f.SPE1.value = "110";
		f.SPS2.value = "110";
		f.SPE2.value = "110";
		break;
	case 5:
		f.ServiceName.value = "SMTP";
		f.SPS1.value = "25";
		f.SPE1.value = "25";
		f.SPS2.value = "25";
		f.SPE2.value = "25";
		break;
	case 7:
		f.ServiceName.value = "PPTP";
		f.SPS1.value = "1723";
		f.SPE1.value = "1723";
		f.SPS2.value = "1723";
		f.SPE2.value = "1723";
		break;
		
	case 8:
		f.ServiceName.value = "TELNET";
		f.SPS1.value = "23";
		f.SPE1.value = "23";
		f.SPS2.value = "23";
		f.SPE2.value = "23";
		break;
	case 9:
		f.ServiceName.value = "WEB";
		f.SPS1.value = "80";
		f.SPE1.value = "80";
		f.SPS2.value = "80";
		f.SPE2.value = "80";
		break;
	case 11:
		f.ServiceName.value = "NetMeeting";
		f.SPS1.value = "1720";
		f.SPE1.value = "1720";
		f.SPS2.value = "1720";
		f.SPE2.value = "1720";
		break;
	default:
		f.ServiceName.value = "";
		f.SPS1.value = "";
		f.SPE1.value = "";
		f.SPS2.value = "";
		f.SPE2.value = "";
	}
}

function EditVserver(i)
{
		
		var s = getCfg("clientList"+i);
		if(s.length > 0)
		{
			var descstr =decomList(s,9,1,";");
			var pip =decomList(s,9,4,";");
			var pnstr=decomList(s,9,5,";");
   			var pwstr=decomList(s,9,2,";");

   			var pwpr=pwstr.split('-');
			if (pwpr.length!=2)
			{
				pwpr[0]=pwstr;
				pwpr[1]=pwstr;
			}

			var pnpr=pnstr.split('-');
			if (pnpr.length!=2)
			{
				pnpr[0]=pnstr;
				pnpr[1]=Number(pnstr)+Number(pwpr[1])-Number(pwpr[0]);
			}
			var tmpipnet = pip.split(".");
			if (tmpipnet[2] && tmpipnet[3])
			{
				f.ip1.value = tmpipnet[2];
				f.ip2.value = tmpipnet[3];
			}
			f.ServiceName.value = descstr;
			f.SPS1.value = pnpr[0];
			f.SPE1.value = pnpr[1];
			//f.SPS1.value = pwpr[0];
			//f.SPE1.value = pwpr[1];
			//f.SPS2.value = pnpr[0];
			//f.SPE2.value = pnpr[1];
			f.SPS2.value = pwpr[0];
			f.SPE2.value = pwpr[1];
			
			
		}
		edit_enable = 1;
		edit_array = i;
}

function reset_value()
{
	var f = document.frmSetup;
	
	addCfg("Services", "service", "0");
	f.ServiceName.value = "";
	f.SPS1.value = "";
	f.SPS2.value = "";
	f.SPE1.value = "";
	f.SPE2.value = "";
	f.ip1.value = "";
	f.ip2.value = "";
	cfg2Form(f);
}


function OpenPASVFtp(f)
{
	
	if(f.pasv_ftp_enable[0].checked == true)
	{
		
		f.pasv_ftp_port.disabled=true;
		f.pasv_ftp_ipaddr.disabled=true;
		f.pasv_ip1.disabled = true;
		f.pasv_ip2.disabled = true;
	}
	else
	{
		f.pasv_ftp_port.disabled=false;
		f.pasv_ftp_ipaddr.disabled=false;
		f.pasv_ip1.disabled = false;
		f.pasv_ip2.disabled = false;
	}

}


function addServer()
{
	var f = document.frmSetup;
	var url;
	
	d1 =parseInt(f.SPS1.value, 10);
	if ( !( d1<65536 && d1>=0) )
	{
		alert(share.sysservserversalerinvalinportstart);
		return;
	}
	
	d2 =parseInt(f.SPE1.value, 10);
	if ( !( d2<65536 && d2>=0) )
	{
		alert(share.sysservserversalerinvalinportend);
		return;
	}
	
	if ( d2 < d1 )
	{
		alert(share.sysservserversalerinstartportgteaterthaninend);
		return;
	}
	
	d3 =parseInt(f.SPS2.value, 10);
	if ( !( d3<65536 && d3>=0) )
	{
		alert(share.sysservserversaleroutvalinportstart);
		return;
	}
	
	d4 =parseInt(f.SPE2.value, 10);
	if ( !( d4<65536 && d4>=0) )
	{
		alert(share.sysservserversaleroutvalinportend);
		return;
	}
	
	if ( d4 < d3 )
	{
		alert(share.sysservserversaleroutstartportgteaterthanoutend);
		return;
	}
	
	if ( (d4 - d3) != (d2 - d1) )
	{
		alert(share.sysservserversalerinoutportrange);
		return;
	} 
	

		for(var i=1; i<=max; i++ )
		{
		
		var uf=getCfg("clientList"+i);
		var t=uf.split(";");
		if (t.length>=6)
		{
			ds = t[2].split("-");
			if ( ds.length == 2 )
			{
				d5 = Number(ds[0]);
				d6 = Number(ds[1]);
			}
			else
			{
				d5 = d6 = Number(t[2]);
			}
			if (edit_enable == 0)
			{
				if ( (d3 >=d5 && d3 <=d6 ) || (d3 <= d5 && d4 >=d6) || ( d4 >= d5 && d4 <= d6) )
				{
					alert(share.sysservserversaleroutportlistsame+i);	
					return;
				}
			} 
		}
	}

	f.ipaddr.value = netip[0] + '.' + netip[1] + '.' + f.ip1.value + '.' + f.ip2.value;
	if (!verifyIP2(f.ipaddr,' '+share.ipaddrnospace)) 
			return ;
	if (!checkLansubnet(LANIP, LANNETMASK, f.ipaddr.value))
	{
		alert(share.sysservserversaleriniplan);
		return;
	}
	
	
	if ( d3 == d4 )
		url = "1;" + f.ServiceName.value + ";" + f.SPS2.value + ";" + "tcp/udp;"+  f.ipaddr.value + ";" +  f.SPS1.value + ";;;";
	else
		//url = "1;" + f.ServiceName.value + ";" + f.SPS2.value + "-" + f.SPE2.value + ";" + "tcp/udp;"+  f.ipaddr.value + ";" +  f.SPS1.value + ";;;";
	  url = "1;" + f.ServiceName.value + ";" + f.SPS2.value + "-" + f.SPE2.value + ";" + "tcp/udp;"+  f.ipaddr.value + ";" +  f.SPS1.value + "-" + f.SPE1.value + ";;;";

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


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=port_forward_list value="">
<input type=hidden name=pasv_ftp_ipaddr value="">
<input type=hidden name=ipaddr value="">



<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(share.sysservserverspassiveftpvssetup)</script></B>
<TABLE width=100% cellSpacing=0 cellPadding=1 border=0>

    <TR>
      <TD class=textCell><script type="text/javascript">Capture(share.sysservserverspassiveftpvstatus)</script></TD>
      <TD class=textCell width=450><input name=pasv_ftp_enable type=radio value=0 onclick=OpenPASVFtp(this.form)>
        <script type="text/javascript">Capture(share.disable)</script>&nbsp;&nbsp;
        <input type=radio name=pasv_ftp_enable value=1  onclick=OpenPASVFtp(this.form)>
        <script type="text/javascript">Capture(share.enable)</script></TD>
    </TR>
    <TR>
      <TD colspan="2" class=textCell>&nbsp;</TD>
    </TR>
    <TR>
      <TD class=textCell><script type="text/javascript">Capture(share.sysservserversftpport)</script></TD>
      <TD class=textCell><input name=pasv_ftp_port DISABLED=TRUE type=text size=5 maxlength=5 onchange=PortCheck(this)></TD>
    </TR>
    <TR>
      <TD class=textCell><script type="text/javascript">Capture(share.sysservserversserip)</script></TD>
      <TD class=textCell>
      <script>
      	var tmpsubip = netip[0] + '.' + netip[1] + '.';
      	document.write(tmpsubip);
      </script>	
      <input DISABLED=true maxlength=3 size=3 name=pasv_ip1>.
      <input DISABLED=true maxlength=3 size=3 name=pasv_ip2>
      </TD>
    </TR>
    <TR>
      <TD colspan="2" class=textCell>&nbsp;</TD>
      </TR>
  </TABLE>
<hr>

<TABLE width=100% border=0 cellPadding=2 cellSpacing=0><TBODY>
<TR><TD class=titleCell colspan=2><B><script type="text/javascript">Capture(share.sysservserversvsersetup)</script></B>
<TR>
<TD class=textCell><script type="text/javascript">Capture(share.sysservserverspresetsetup)</script><TD class=textCell  width=450>
<select name=Services onChange=selectService(document.frmSetup);>
<option value=0>-- select one --
<option value=2>FTP (port: 21)
<option value=3>ISAKMP (port: 500)
<option value=4>Email(POP3) (port: 110)
<option value=5>Email(SMTP) (port: 25)
<option value=7>PPTP (port: 1723)
<option value=8>TELNET (port: 23)
<option value=9>WEB(http) (port: 80)
<option value=11>NetMeeting (port: 1720) 
</select>
<TR><TD class=textCell><script type="text/javascript">Capture(share.sysservserverssername)</script><TD class=textCell><input name=ServiceName size=15 maxlength=16>
<TR><TD class=textCell><script type="text/javascript">Capture(share.sysservserversoutport)</script><TD class=textCell><input name=SPS2 size=5 maxlength=5 onchange=PortCheck(this)>&nbsp;--&nbsp;<input name=SPE2 size=5 maxlength=5 onchange=PortCheck(this)>
<TR><TD class=textCell><script type="text/javascript">Capture(share.sysservserversinport)</script><TD class=textCell><input name=SPS1 size=5 maxlength=5 onchange=PortCheck(this)>&nbsp;--&nbsp;<input name=SPE1 size=5 maxlength=5 onchange=PortCheck(this)>
<TR><TD class=textCell><script type="text/javascript">Capture(share.sysservserversinserip)</script><TD class=textCell>
<script>
	var tmpsubip = netip[0] + '.' + netip[1] + '.';
	document.write(tmpsubip);
</script>
<input name=ip1 maxlength=3 size=3>.
<input name=ip2 maxlength=3 size=3>

<tr><td><td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=button class=mainbutton name=addEntry id="addtolist1" onclick=addServer()><script type="text/javascript">document.getElementById("addtolist1").value=share.addtolist</script>
</TABLE>
<div id=List></div>
</TABLE>
</td>
</tr>
<SCRIPT>
	
function ChangeTable(t)
{
	f = document.frmSetup;

	EditVserver(t.options[t.selectedIndex].value);
	f.addEntry.value=share.refreshselect;
	document.getElementById("btnNew").style.visibility ="visible";
	document.getElementById("delsel").disabled = false;
}
function delSelected(t)
{
	var f = document.frmSetup;
	var i=document.getElementById("vserl").selectedIndex;
	var iii = i + 1;
	
	setCfg("clientList"+iii,"");
	var tmpcname = "clientList"+iii;
	addCfg(tmpcname, "delslec", "");
	
	f.addEntry.value=share.addtolist;
	reset_value();
	document.getElementById("delsel").disabled = true;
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
	document.getElementById("delsel").disabled = true;
}

function showList()
{
	var m = '';
	 m = '<table width=503 border="0" cellpadding="2" cellspacing="2">';

	m += '<tr><td align=right><select multiple id=vserl name=vserver_t size=9 onchange=ChangeTable(this) style=\"width:90%;\">';

	

	
	for(var i=1; i<=max; i++ )
	{
		
		var s = getCfg("clientList"+i);
		
		if(s.length > 0)
		{
			var descstr =decomList(s,9,1,";");
			var pip =decomList(s,9,4,";");
			var pnstr=decomList(s,9,5,";");
   			var pwstr=decomList(s,9,2,";");



   			var pwpr=pwstr.split('-');
			if (pwpr.length!=2)
			{
				pwpr[0]=pwstr;
				pwpr[1]=pwstr;
			}

			var pnpr=pnstr.split('-');
			if (pnpr.length!=2)
			{
				pnpr[0]=pnstr;
				pnpr[1]=Number(pnstr)+Number(pwpr[1])-Number(pwpr[0]);
			}

			m+='<option value=' + i + '>';
			m += pip + ' => ' + descstr + ' => ';
			//m += pnpr[0] + '-' + pnpr[1] + ' => ';
		  m += pwpr[0] + '-' + pwpr[1] + ' => ';
		  m += pnpr[0] + '-' + pnpr[1];

			m += '</option>';
		}
	}
	
	m += '</select>';

	m += '<tr><td align=right><INPUT class=mainbutton id=delsel name=delSelButton type=button value='+share.delselect+' disabled onClick=delSelected(this.form)>';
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
