<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>
	
addCfg("hostid","TCPproto","<% nvram_get("hostid"); %>");
addCfg("restarttime","TCPproto","<% nvram_get("restarttime"); %>");

addCfg("selectclient","Client ON","<% nvram_get("openclient"); %>");
addCfg("selectclipro","Protocol","<% nvram_get("selectclipro"); %>");
addCfg("hostip","Connect2URL","<% nvram_get("hostip"); %>");
addCfg("selectclipro","Protocol","<% nvram_get("selectclipro"); %>");
addCfg("contcpport","TCP Port","<% nvram_get("contcpport"); %>");
addCfg("conudpport","UDP Port","<% nvram_get("conudpport"); %>");

addCfg("selectclipro_1","Protocol","<% nvram_get("selectclipro_1"); %>");
addCfg("hostip_1","Connect2URL","<% nvram_get("hostip_1"); %>");
addCfg("selectclipro_1","Protocol","<% nvram_get("selectclipro_1"); %>");
addCfg("contcpport_1","TCP Port","<% nvram_get("contcpport_1"); %>");
addCfg("conudpport_1","UDP Port","<% nvram_get("conudpport_1"); %>");

addCfg("selectclipro_2","Protocol","<% nvram_get("selectclipro_2"); %>");
addCfg("hostip_2","Connect2URL","<% nvram_get("hostip_2"); %>");
addCfg("selectclipro_2","Protocol","<% nvram_get("selectclipro_2"); %>");
addCfg("contcpport_2","TCP Port","<% nvram_get("contcpport_2"); %>");
addCfg("conudpport_2","UDP Port","<% nvram_get("conudpport_2"); %>");

addCfg("selectclipro_3","Protocol","<% nvram_get("selectclipro_3"); %>");
addCfg("hostip_3","Connect2URL","<% nvram_get("hostip_3"); %>");
addCfg("selectclipro_3","Protocol","<% nvram_get("selectclipro_3"); %>");
addCfg("contcpport_3","TCP Port","<% nvram_get("contcpport_3"); %>");
addCfg("conudpport_3","UDP Port","<% nvram_get("conudpport_3"); %>");

addCfg("selectclipro_4","Protocol","<% nvram_get("selectclipro_4"); %>");
addCfg("hostip_4","Connect2URL","<% nvram_get("hostip_4"); %>");
addCfg("selectclipro_4","Protocol","<% nvram_get("selectclipro_4"); %>");
addCfg("contcpport_4","TCP Port","<% nvram_get("contcpport_4"); %>");
addCfg("conudpport_4","UDP Port","<% nvram_get("conudpport_4"); %>");
		
addCfg("selectserver","Server ON","<% nvram_get("selectserver"); %>");
addCfg("selectserpro","Protocol","<% nvram_get("selectserpro"); %>");
addCfg("serudpport","Server UDP Port","<% nvram_get("serudpport"); %>");
addCfg("sertcpport","Server TCP Port","<% nvram_get("sertcpport"); %>");

addCfg("selectbaud","Baud","<% nvram_get("selectbaud"); %>");
addCfg("selectpolicy","Policy","<% nvram_get("selectpolicy"); %>");
addCfg("comservparity","comservparity","<% nvram_get("comservparity"); %>");
addCfg("comservflowctl","comservflowctl","<% nvram_get("comservflowctl"); %>");
addCfg("comservdatabit","comservdatabit","<% nvram_get("comservdatabit"); %>");
addCfg("timeout","Timeout","<% nvram_get("timeout"); %>");
addCfg("amount","Amount","<% nvram_get("amount"); %>");
addCfg("stopchar","stopchar","<% nvram_get("stopchar"); %>");
addCfg("wb_comserver_func_enable","comserver_func_enable","<% nvram_get("comserver_func_enable"); %>");		

addCfg("com2serv_wildcard","com2serv_wildcard", "<% nvram_get("com2serv_wildcard"); %>" );
addCfg("com2serv_heartbeattime", "com2serv_heartbeattime", "<% nvram_get("com2serv_heartbeattime"); %>");

addCfg("com2serv_socketdealy","com2serv_socketdealy", "<% nvram_get("com2serv_socketdealy"); %>" );
addCfg("com2serv_socketdealyreboot", "com2serv_socketdealyreboot", "<% nvram_get("com2serv_socketdealyreboot"); %>");

var func_enable="<% nvram_get("comserver_func_enable"); %>";		
var comser_enable ="<% nvram_get("comser_enable");%>";
var selectdail_uart1 ="<% nvram_get("selectdail_uart"); %>";
var hostip = "<% nvram_get("hostip");%>";
var client = "<% nvram_get("selectclient");%>";
var clipro="<% nvram_get("selectclipro");%>";
var server="<% nvram_get("selectserver");%>";
var serpro="<% nvram_get("selectserpro");%>";
//var prototcp = "<% nvram_get("prototcp");%>";
//var amount = "<% nvram_get("amount");%>";	


var serproflag = 0;
	
<% runtime_var(); %>

function init(f)
{
	if(comser_enable == 0)
	{
		f.comser_enable[0].checked = true;
	}
	else if(comser_enable == 1)
	{
		f.comser_enable[1].checked = true;
	}
	else
	{
		f.comser_enable[0].checked = true;
	}

	cfg2Form(f);
	
	checkval(f);
	
	initclient(f);
	changeclient(f);

	initserver(f);
	initserpro(f);
	
	initvalue(f);
	selpolicy(f);
		
	if ( selectdail_uart1 =="1" )
	{
		alert(share.selecteduart1);
		disable_all(f);
	}	
}

function initvalue(f)
{
		if(hostip==""){
			f.hostip.value = f.hostip.value;
		}else{
			f.hostip.value = hostip;
		}
		//f.amount.value = amount;
			
}

function submitF(f) 
{
	
	
	if(f.hostip.value=="" )
	{ 
      		alert(share.comserveripaddrerror); 
      		return; 
	}        

	if( f.stopchar.value=="" || parseInt(f.stopchar.value, 16)<0 || parseInt(f.stopchar.value, 16)>255 )
	{
		alert(share.comserverstopcharerror);
		return;
	} 
	
	if (f.wb_comserver_func_enable.checked)
		f.comserver_func_enable.value=1;
	else
		f.comserver_func_enable.value=0;
	
	form2Cfg(f);
	
	f.submit_button.value = "com2server";

	f.action.value = "Apply";

	f.submit();
	
}

function checkval(f)
{
	if ( f.comser_enable[0].checked == true )
	{
		f.hostid.disabled = true;
		f.restarttime.disabled = true;
		f.selectserver.disabled = true;
		//f.serverip.disabled = true;
		f.selectserpro.disabled = true;
		f.sertcpport.disabled = true;
		f.serudpport.disabled = true;
		f.selectclient.disabled = true;
		
		f.hostip.disabled = true;
		f.selectclipro.disabled = true;
		f.contcpport.disabled = true;
		f.conudpport.disabled = true;

		f.hostip_1.disabled = true;
		f.selectclipro_1.disabled = true;
		f.contcpport_1.disabled = true;
		f.conudpport_1.disabled = true;
		
		f.hostip_2.disabled = true;
		f.selectclipro_2.disabled = true;
		f.contcpport_2.disabled = true;
		f.conudpport_2.disabled = true;
		
		f.hostip_3.disabled = true;
		f.selectclipro_3.disabled = true;
		f.contcpport_3.disabled = true;
		f.conudpport_3.disabled = true;
		
		f.hostip_4.disabled = true;
		f.selectclipro_4.disabled = true;
		f.contcpport_4.disabled = true;
		f.conudpport_4.disabled = true;

		//f.selectbaud.disabled = true;
		f.selectpolicy.disabled = true;
		f.timeout.disabled = true;
		f.amount.disabled = true;
	}
	else
	{
		f.hostid.disabled = false;
		f.restarttime.disabled = false;
		f.selectserver.disabled = false;
		//f.serverip.disabled = false;
		f.selectserpro.disabled = false;
		f.sertcpport.disabled = false;
		f.serudpport.disabled = false;
		f.selectclient.disabled = false;

		f.hostip.disabled = false;
		f.selectclipro.disabled = false;

		f.hostip_1.disabled = false;
		f.selectclipro_1.disabled = false;

		f.hostip_2.disabled = false;
		f.selectclipro_2.disabled = false;

		f.hostip_3.disabled = false;
		f.selectclipro_3.disabled = false;

		f.hostip_4.disabled = false;
		f.selectclipro_4.disabled = false;

		changeclipro(f);
		changeclipro_1(f);
		changeclipro_2(f);
		changeclipro_3(f);
		changeclipro_4(f);
		
		//f.selectbaud.disabled = false;
		f.selectpolicy.disabled = false;
		f.timeout.disabled = false;
		f.amount.disabled = false;	
	}
}

function enable_all(f)
{
	if (f.wb_comserver_func_enable.checked)
		ShowDocumentId( "allsettings" );
		
	else
		HiddenDocumentId( "allsettings" );
}

function disable_all(f)
{
	f.comser_enable[0].disabled = true;
	f.comser_enable[1].disabled = true;
	f.hostid.disabled = true;
	f.restarttime.disabled = true;
	f.selectserver.disabled = true;
	//f.serverip.disabled = true;
	f.selectserpro.disabled = true;
	f.sertcpport.disabled = true;
	f.serudpport.disabled = true;
	f.selectclient.disabled = true;

	f.hostip.disabled = true;
	f.selectclipro.disabled = true;
	f.contcpport.disabled = true;
	f.conudpport.disabled = true;

	f.hostip_1.disabled = true;
	f.selectclipro_1.disabled = true;
	f.contcpport_1.disabled = true;
	f.conudpport_1.disabled = true;

	
	f.hostip_2.disabled = true;
	f.selectclipro_2.disabled = true;
	f.contcpport_2.disabled = true;
	f.conudpport_2.disabled = true;

	f.hostip_3.disabled = true;
	f.selectclipro_3.disabled = true;
	f.contcpport_3.disabled = true;
	f.conudpport_3.disabled = true;

	f.hostip_4.disabled = true;
	f.selectclipro_4.disabled = true;
	f.contcpport_4.disabled = true;
	f.conudpport_4.disabled = true;

	f.selectbaud.disabled = true;
	f.comservparity.disabled = true;
	f.comservflowctl.disabled = true;
	f.comservdatabit.disabled = true;
	f.selectpolicy.disabled = true;
	f.timeout.disabled = true;
	f.amount.disabled = true;
	
}

function initclient(f)
{
	if(client=="clienton")
	{			
		f.selectclient.options.selectedIndex=1;
	}
	else if(client =="clientoff")
	{	
			
		f.selectclient.options.selectedIndex=0;				
	}
	changeclipro(f);
	changeclipro_1(f);
	changeclipro_2(f);
	changeclipro_3(f);
	changeclipro_4(f);
}


function changeclipro(f)
{
	
	if(f.selectclipro.options.selectedIndex==0)
	{
		f.contcpport.disabled = false;
		f.conudpport.disabled = true;
	}

	if(f.selectclipro.options.selectedIndex==1)
	{		
		f.contcpport.disabled = true;
		f.conudpport.disabled = false;
	}
	
	if(f.selectclipro.options.selectedIndex==2)
	{
		f.contcpport.disabled = false;
		f.conudpport.disabled = false;
	}
}

function changeclipro_1(f)
{
	
	if(f.selectclipro_1.options.selectedIndex==0)
	{
		f.contcpport_1.disabled = false;
		f.conudpport_1.disabled = true;
	}

	if(f.selectclipro_1.options.selectedIndex==1)
	{		
		f.contcpport_1.disabled = true;
		f.conudpport_1.disabled = false;
	}
	
	if(f.selectclipro_1.options.selectedIndex==2)
	{
		f.contcpport_1.disabled = false;
		f.conudpport_1.disabled = false;
	}
}

function changeclipro_2(f)
{
	
	if(f.selectclipro_2.options.selectedIndex==0)
	{
		f.contcpport_2.disabled = false;
		f.conudpport_2.disabled = true;
	}

	if(f.selectclipro_2.options.selectedIndex==1)
	{		
		f.contcpport_2.disabled = true;
		f.conudpport_2.disabled = false;
	}
	
	if(f.selectclipro_2.options.selectedIndex==2)
	{
		f.contcpport_2.disabled = false;
		f.conudpport_2.disabled = false;
	}
}

function changeclipro_3(f)
{
	
	if(f.selectclipro_3.options.selectedIndex==0)
	{
		f.contcpport_3.disabled = false;
		f.conudpport_3.disabled = true;
	}

	if(f.selectclipro_3.options.selectedIndex==1)
	{		
		f.contcpport_3.disabled = true;
		f.conudpport_3.disabled = false;
	}
	
	if(f.selectclipro_3.options.selectedIndex==2)
	{
		f.contcpport_3.disabled = false;
		f.conudpport_3.disabled = false;
	}
}

function changeclipro_4(f)
{
	
	if(f.selectclipro_4.options.selectedIndex==0)
	{
		f.contcpport_4.disabled = false;
		f.conudpport_4.disabled = true;
	}

	if(f.selectclipro_4.options.selectedIndex==1)
	{		
		f.contcpport_4.disabled = true;
		f.conudpport_4.disabled = false;
	}
	
	if(f.selectclipro_4.options.selectedIndex==2)
	{
		f.contcpport_4.disabled = false;
		f.conudpport_4.disabled = false;
	}
}

function changeclient(f)
{			
		if(f.selectclient.options.selectedIndex==1)
		{
			document.getElementById("connect2all").style.display=style_display_on();		
		}
		else if(f.selectclient.options.selectedIndex==0)
		{
			document.getElementById("connect2all").style.display="none";		
		}
}

function initserver(f)
{
	if(server=="serveron")
	{			
		f.selectserver.options.selectedIndex=1;
		//document.getElementById("serverip").style.display=style_display_on();
		document.getElementById("selectserpro").style.display=style_display_on();
		document.getElementById("sertcpport").style.display=style_display_on();
		document.getElementById("serudpport").style.display=style_display_on();	
	}else if(client =="serveroff")
	{	
			
		f.selectserver.options.selectedIndex=0;
		//document.getElementById("serverip").style.display="none";
		document.getElementById("selectserpro").style.display="none";
		document.getElementById("sertcpport").style.display="none";
		document.getElementById("serudpport").style.display="none";
				
	}

}

function changeserver(f)
{
	if(f.selectserver.options.selectedIndex==1)
	{
				
		//document.getElementById("serverip").style.display=style_display_on();
		document.getElementById("selectserpro").style.display=style_display_on();
		if(serpro=="tcp"){
			f.selectserpro.options.selectedIndex=0;
			document.getElementById("serudpport").style.display="none";
			document.getElementById("sertcpport").style.display=style_display_on();		
		}
		else if(serpro=="udp")
		{
			f.selectserpro.options.selectedIndex=1;
			document.getElementById("sertcpport").style.display="none";
			document.getElementById("serudpport").style.display=style_display_on();
		}
		else if(serpro=="tcp,udp")
		{
			f.selectserpro.options.selectedIndex=2;
			document.getElementById("serudpport").style.display=style_display_on();
			document.getElementById("sertcpport").style.display=style_display_on();	
		}
	}
	else if(f.selectserver.options.selectedIndex==0)
	{
		//document.getElementById("serverip").style.display="none";
		document.getElementById("selectserpro").style.display="none";
		document.getElementById("sertcpport").style.display="none";
		document.getElementById("serudpport").style.display="none";
	}
}

function selpolicy(f)
{
	document.getElementById("timespanid").style.display="none";
	document.getElementById("amountid").style.display="none";
	document.getElementById("stopcharid").style.display="none";
	if(f.selectpolicy.options.selectedIndex==1)
		document.getElementById("timespanid").style.display=style_display_on();
	else if(f.selectpolicy.options.selectedIndex==2)
		document.getElementById("amountid").style.display=style_display_on();
	else if(f.selectpolicy.options.selectedIndex==3)
	{
		document.getElementById("timespanid").style.display=style_display_on();
		document.getElementById("amountid").style.display=style_display_on();
	}
	else if(f.selectpolicy.options.selectedIndex==4)
		document.getElementById("stopcharid").style.display=style_display_on();
	
				
}

function initserpro(f)
{
		
		if(server=="serveroff"){
				//document.getElementById("serverip").style.display="none";
				document.getElementById("selectserpro").style.display="none";
				document.getElementById("sertcpport").style.display="none";
				document.getElementById("serudpport").style.display="none";
		}else
		{	
				if(serpro=="tcp"){
					f.selectserpro.options.selectedIndex=0;
					document.getElementById("serudpport").style.display="none";
					document.getElementById("sertcpport").style.display=style_display_on();		
				}else if(serpro=="udp")
				{
						f.selectserpro.options.selectedIndex=1;
						document.getElementById("sertcpport").style.display="none";
						document.getElementById("serudpport").style.display=style_display_on();
				}else if(serpro=="tcp,udp"){
						f.selectserpro.options.selectedIndex=2;
					document.getElementById("serudpport").style.display=style_display_on();
					document.getElementById("sertcpport").style.display=style_display_on();	
				}
		}
}

function changeserpro(f)
{
	if(f.selectserpro.options.selectedIndex==0){
			document.getElementById("serudpport").style.display="none";
			document.getElementById("sertcpport").style.display=style_display_on();
	}
	if(f.selectserpro.options.selectedIndex==1)
	{		
			document.getElementById("sertcpport").style.display="none";
			document.getElementById("serudpport").style.display=style_display_on();
	}	
	if(f.selectserpro.options.selectedIndex==2)
	{
			document.getElementById("serudpport").style.display=style_display_on();
			document.getElementById("sertcpport").style.display=style_display_on();	
	}
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<input type=hidden name=comserver_func_enable>


<table width="100%"  border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	<table cellSpacing=0 cellPadding=2 border=0 width=100%>
		<tr>
			<td colspan=2 class=titleCell><B><script type="text/javascript">Capture(share.syssercomserversetup)</script></B></td>
		</tr>

		<tr>
			<td width=100 class=textCell height=20><script type="text/javascript">Capture(share.syssercomserversetup)</script></td>
			<td witdh=396 align=left>
				<input type=checkbox name=wb_comserver_func_enable onclick=enable_all(this.form)>&nbsp;<script type="text/javascript">Capture(share.enable)</script>
			</td>
		</tr>
		<tr>
		<td colspan=2 valign=top>
		<script>
		if ( func_enable =="1" ) 
			document.write( "<table id=allsettings cellSpacing=0 cellPadding=2 border=0 width=100%>" );
		else
			document.write( "<table id=allsettings cellSpacing=0 cellPadding=2 border=0 width=100% style='display:none'>" );
		</script>
		
		<tr>
			<td  width=100 class=textCell height=20><script type="text/javascript">Capture(share.syssercomserver)</script></td>
			<td class=textCell>
				<input type=radio name=comser_enable value=0 onclick=checkval(this.form)>&nbsp;<script type="text/javascript">Capture(share.syssercomserverdisable)</script>
				<input type=radio name=comser_enable value=1 onclick=checkval(this.form)>&nbsp;<script type="text/javascript">Capture(share.syssercomserverenable)</script>
			</td>
		</tr>
		
		
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverhostid)</script></td>
			<td class=textCell>
				<input type=text name=hostid value="ABCED" maxlength=31 size=25>
			</td>
		</tr>
		
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverrestime)</script></td>
			<td class=textCell>
				<input type=text name=restarttime value="5" maxlength=5 size=5><script type="text/javascript">Capture(share.syssercomserverminute)</script>
			</td>
		</tr>

		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverhbwildcard)</script></td>
			<td class=textCell>
				<input type=text name=com2serv_wildcard  maxlength=80 size=25>&nbsp;<script>Capture(share.syssercomserverhbwildcardnote)</script>
			</td>
		</tr>
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverhbtime)</script></td>
			<td class=textCell>
				<input type=text name=com2serv_heartbeattime value="5" maxlength=5 size=5>&nbsp;<script type="text/javascript">Capture(share.syssercomserverhbtimenote)</script>
			</td>
		</tr>
		<tr><td colspan=2><hr></td>	
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserversocketdelay)</script></td>
			<td class=textCell>
				<input type=text name=com2serv_socketdealy  maxlength=5 size=5>&nbsp;<script>Capture(share.syssercomserversocketdelay2)</script>
			</td>
		</tr>
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserversocketdelayreboot)</script></td>
			<td class=textCell>
				<input type=text name=com2serv_socketdealyreboot  maxlength=5 size=5>&nbsp;<script type="text/javascript">Capture(share.syssercomserversocketdelayreboot2)</script>
			</td>
		</tr>
		
		<tr><td colspan=2><hr></td>		
		<tr>
			<td class=textCell height=20><B><FONT color="blue"><script type="text/javascript">Capture(share.syssercomserverconnect)</script></td></B>
			<td class=textCell>
				<select name="selectclient" onchange="changeclient(this.form)">
						<option value="clientoff" >OFF</option>
						<option value="clienton" >ON</option>
				</select>
			</td>
		</tr>

		<tr id="connect2all" >
		<td >
		<td class=textCell>
		<table cellSpacing=0 cellPadding=2 border=0 width=85%>
		<tr>
		<td width=16 class=textCell height=20>&nbsp;</td>
		<td width=160 class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverhostip)</script></td>
		<td width=100 class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverprotocol)</script></td>
		<td width=60 class=textCell height=20><script type="text/javascript">Capture(share.syssercomservercomtcpport)</script></td>
		<td width=60 class=textCell height=20><script type="text/javascript">Capture(share.syssercomservercomudpport)</script></td>
				
		<tr id="connect2" >
			<td class=textCell align=right>1.</td>
			<td class=textCell>
				<input type=text name="hostip" value="192.168.1.10" maxlength=31 size=25>
			</td>
		
			<td class=textCell>
				<select name="selectclipro" onchange="changeclipro(this.form)">
						<option value="tcp"  >TCP</option>
						<option value="udp"  >UDP</option>
						<option value="tcp,udp" >TCP&UDP</option>
				</select>	
			</td>
			
			<td class=textCell id="contcpport">
				<input type=text name=contcpport value="" maxlength=5 size=5 >
			</td>
		
			<td class=textCell id="conudpport">
				<input type=text name=conudpport value="" maxlength=5 size=5>
			</td>
		</tr>

		<tr id="connect2_1" >
			<td class=textCell align=right>2.</td>
			<td class=textCell>
				<input type=text name="hostip_1" value="" maxlength=31 size=25>
			</td>
		
			<td class=textCell>
				<select name="selectclipro_1" onchange="changeclipro_1(this.form)">
						<option value="tcp"  >TCP</option>
						<option value="udp"  >UDP</option>
						<option value="tcp,udp" >TCP&UDP</option>
				</select>	
			</td>
			
			<td class=textCell id="contcpport_1">
				<input type=text name=contcpport_1 value="" maxlength=5 size=5 >
			</td>
		
			<td class=textCell id="conudpport_1">
				<input type=text name=conudpport_1 value="" maxlength=5 size=5>
			</td>
		</tr>

		<tr id="connect2_2" >
			<td class=textCell align=right>3.</td>
			<td class=textCell>
				<input type=text name="hostip_2" value="" maxlength=31 size=25>
			</td>
		
			<td class=textCell>
				<select name="selectclipro_2" onchange="changeclipro_2(this.form)">
						<option value="tcp"  >TCP</option>
						<option value="udp"  >UDP</option>
						<option value="tcp,udp" >TCP&UDP</option>
				</select>	
			</td>
			
			<td class=textCell id="contcpport_2">
				<input type=text name=contcpport_2 value="" maxlength=5 size=5 >
			</td>
		
			<td class=textCell id="conudpport_2">
				<input type=text name=conudpport_2 value="" maxlength=5 size=5>
			</td>
		</tr>

		<tr id="connect2_3" >
			<td class=textCell align=right>4.</td>
			<td class=textCell>
				<input type=text name="hostip_3" value="" maxlength=31 size=25>
			</td>
		
			<td class=textCell>
				<select name="selectclipro_3" onchange="changeclipro_3(this.form)">
						<option value="tcp"  >TCP</option>
						<option value="udp"  >UDP</option>
						<option value="tcp,udp" >TCP&UDP</option>
				</select>	
			</td>
			
			<td class=textCell id="contcpport_3">
				<input type=text name=contcpport_3 value="" maxlength=5 size=5 >
			</td>
		
			<td class=textCell id="conudpport_3">
				<input type=text name=conudpport_3 value="" maxlength=5 size=5>
			</td>
		</tr>

		
		<tr id="connect2_4" >
			<td class=textCell align=right>5.</td>
			<td class=textCell>
				<input type=text name="hostip_4" value="" maxlength=31 size=25>
			</td>
		
			<td class=textCell>
				<select name="selectclipro_4" onchange="changeclipro_4(this.form)">
						<option value="tcp"  >TCP</option>
						<option value="udp"  >UDP</option>
						<option value="tcp,udp" >TCP&UDP</option>
				</select>	
			</td>
			
			<td class=textCell id="contcpport_4">
				<input type=text name=contcpport_4 value="" maxlength=5 size=5 >
			</td>
		
			<td class=textCell id="conudpport_4">
				<input type=text name=conudpport_4 value="" maxlength=5 size=5>
			</td>
		</tr>
		</table>
		</td>
		</tr>
		<tr><td colspan=2><hr></td>
		<tr id = server>
			<td class=textCell height=20><B><font color="blue"><script type="text/javascript">Capture(share.syssercomserverserver)</script></td></B>
			<td class=textCell>
				<select name="selectserver" onchange="changeserver(this.form)">
				<option value="serveroff" >OFF</option>
				<option value="serveron"  >ON</option>
				</select>
			</td>
		</tr>
		
		<!-- <tr id=serverip>
			<td width=150 class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverip)</script></td>
			<td class=textCell>
				<input type=text name=serverip  maxlength=31 size=25>
			</td>
		</tr> -->
		
		<tr id=selectserpro>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverprotocol)</script></td>
				<td class=textCell>
				<select name="selectserpro" onchange="changeserpro(this.form)">
						<option value="tcp"  >TCP</option>
						<option value="udp" >UDP</option>
						<option value="tcp,udp"  >TCP&UDP</option>
				</select>
			</td>
		</tr>
		
		<tr id=sertcpport>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomservercomtcpport)</script></td>
			<td class=textCell>
				<input type=text name=sertcpport value="" maxlength=31 size=5>&nbsp;(1024~65535)
			</td>
		</tr>
				
		<tr id=serudpport>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomservercomudpport)</script></td>
			<td class=textCell>
				<input type=text name=serudpport value="" maxlength=31 size=5>&nbsp;(1024~65535)
			</td>
		</tr>

		<tr>
			<td colspan=2><hr/></td>
		</tr>
		<tr>
			<td colspan=2 class=titleCell><B><script type="text/javascript">Capture(share.syssercomservercom)</script></B> 
			</td>
		</tr>
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomserverbaud)</script></td>
			<td class=textCell colspan=2>
				<select name="selectbaud">
				<option value="110"  >110</option>				
				<option value="300"  >300</option>				
				<option value="600"  >600</option>				
				<option value="1200"  >1200</option>				
				<option value="2400"  >2400</option>				
				<option value="4800"  >4800</option>				
				<option value="9600"  >9600</option>
				<option value="14400"  >14400</option>
				<option value="19200"  >19200</option>
				<option value="38400"  >38400</option>
				<option value="57600"  >57600</option>
				<option value="115200"  >115200</option>
				<option value="128000"  >128000</option>
				
			</td>
		</tr>
		
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.sysserser2netparity)</script></td>
			<td class=textCell colspan=2>

				<select name=comservparity>
				<option value=N>NONE</option>
				<option value=E>EVEN</option>
				<option value=O>ODD</option>
				</select>
			</td>
		</tr>

		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.sysserser2netflowctl)</script></td>
			<td class=textCell colspan=2>
				<select name=comservflowctl>
				<option value=N>NONE</option>
				<option value=X>XON/XOFF</option>
				<option value=R>RTS/CTS</option>
				</select>
			</td>
		</tr>
	
		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.sysserser2netdatabit)</script></td>
			<td class=textCell colspan=2>
	
				<select name=comservdatabit>
				<option value="7N2">7 IN 2</option>
				<option value="8N1">8 IN 1</option>
			</select>
			</td>
		</tr>

		<tr>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomservercachepolicy)</script></td>
			<td class=textCell colspan=2>
				<select name="selectpolicy" onchange=selpolicy(this.form)>
				<option value="auto" ><script>Capture(share.syssercomauto)</script> </option>
				<option value="timespan" > <script>Capture(share.syssercomtimespan)</script> </option>
				<option value="amount" > <script>Capture(share.syssercomamount)</script></option>
				<option value="timespan,amount" ><script>Capture(share.syssercomtimeamount)</script> </option>
				<option value="stopchar" ><script>Capture(share.syssercomspecchar)</script> </option>
		</td>
		</tr>
		
		<tr id=timespanid>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomservercachetimespan)</script></td>
			<td class=textCell>
				<input type=text name=timeout value="" maxlength=31 size=5><script type="text/javascript">Capture(share.syssercomservercachetime)</script>
			</td>
		</tr>

		<tr id=amountid>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomservercacheAmount)</script></td>
			<td class=textCell>
			<select name="amount">
				<option value="64">64&nbsp<script type="text/javascript">Capture(share.syssercomservercachenum)</script></option>
				<option value="128">128&nbsp<script type="text/javascript">Capture(share.syssercomservercachenum)</script></option>
				<option value="256">256&nbsp<script type="text/javascript">Capture(share.syssercomservercachenum)</script></option>
				<option value="512">512&nbsp<script type="text/javascript">Capture(share.syssercomservercachenum)</script></option>
				<option value="1024">1024&nbsp<script type="text/javascript">Capture(share.syssercomservercachenum)</script></option>
				<option value="2048">2048&nbsp<script type="text/javascript">Capture(share.syssercomservercachenum)</script></option>
			</select>
			</td>
		</tr>
		<tr id=stopcharid>
			<td class=textCell height=20><script type="text/javascript">Capture(share.syssercomspecchartitle)</script></td>
			<td class=textCell>
				<input type=text name=stopchar value="" maxlength=4 size=5><script type="text/javascript">Capture(share.syssercomspeccharnote)</script>
			</td>
		</tr>
	</table>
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
</BODY></HTML>
