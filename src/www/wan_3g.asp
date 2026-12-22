<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
addCfg("auto_dial", "auto_dial_3g", "<% nvram_get("auto_dial_3g"); %>" );
addCfg("auto_sel", "auto_sel3g", "<% nvram_get("auto_sel3g"); %>" );
addCfg("ISP_3g", "ISP_3g", "<% nvram_get("ISP_3g"); %>" );
addCfg("dial_3g_failed_total", "dial_3g_failed_total", "<% nvram_get("dial_3g_failed_total"); %>" );
addCfg("selectdail_uart1",  "selectdail_uart1", "<% nvram_get("selectdail_uart"); %>" );
addCfg("extend_atcmd","extend_atcmd",'<% nvram_get("extend_atcmd"); %>' );
addCfg("pppd_auth", "pppd_auth", "<% nvram_get("pppd_auth"); %>" );

addCfg("wan_dns1", "wan_dns1", "<% nvram_get("wan_dns1"); %>" );
addCfg("wan_dns2", "wan_dns2", "<% nvram_get("wan_dns2"); %>" );

addCfg("Network_ChinaTele", "Network_ChinaTele", "<% nvram_get("Network_ChinaTele"); %>" );
addCfg("Network_ChinaMobile", "Network_ChinaMobile", "<% nvram_get("Network_ChinaMobile"); %>" );
addCfg("Network_ChinaUnicom", "Network_ChinaUnicom", "<% nvram_get("Network_ChinaUnicom"); %>" );
addCfg("UserDefinedNetworkTypes", "UserDefinedNetworkTypes", "<% nvram_get("UserDefinedNetworkTypes"); %>" );

var userDefineNetwork = "<% nvram_get("UserDefinedNetworkTypes"); %>";

var seleuart = "<% nvram_get("selectdail_uart"); %>";

<% runtime_var(); %>

var data = new Array(<% AllISPList(); %>);



function submitF(f){

	if (!verifyIP0(f.wan_dns1,share.wanethernetdnsipaddr)) return ;
    		
    	if (!verifyIP0(f.wan_dns2,share.wanethernetdnsipaddr)) return ;
    	s1 = combinIP2(f.wan_dns1);
    	s2 = combinIP2(f.wan_dns2);
    	
    	if ( (s1 != "" && s1 != "0.0.0.0") || (s2 != "" && s2 != "0.0.0.0") )
    		f.wan_dns_enable.value=1;
    	else
    		f.wan_dns_enable.value=0;
    	
	if (f.selectdail_uart1[0].checked==true )
		f.selectdail_uart.value = 0;
	else
		f.selectdail_uart.value = 1;

	if (f.auto_dial.checked)
		f.auto_dial_3g.value=1;
	else
		f.auto_dial_3g.value=0;
	
	if (f.auto_sel.checked)
	{
		f.auto_sel3g.value=1;
		/*if ( f.wan_check_mode.value == 0 )
		{
			r = confirm(share.enablewanmonitor);
			if ( r )
				f.wan_check_mode.value = 1;
		}*/	
	}
	else
	{
		f.auto_sel3g.value=0;
		
		/*if ( f.wan_check_mode.value == 1 )
		{
			r = confirm(share.closewanmonitor);
			if ( r )
				f.wan_check_mode.value = 0;
		}*/	
	} 
	if ( userDefineNetwork != f.UserDefinedNetworkTypes.value && f.UserDefinedNetworkTypes.value != 0 )
		f.save_3g_networktype.value = 1;
	
	f.submit_button.value = "wan_3g";

	f.action.value = "Apply";

  	f.submit();
}

function is4G ()
{
	if ( usb_product=="5c6:9025" || usb_product=="5c6:9091" 
		|| usb_product=="5c6:90b6" || usb_product=="5c6:f601" 
		|| usb_product=="1d9f:9c05" || usb_product=="1d9f:9c06"
		|| usb_product=="5c6:8080" || usb_product=="12d1:1c51" 
		|| usb_product=="1286:4e3d" || usb_product=="1286:4e31" )
		return 1;
	else
		return 0;

}

function nwDisp(f)
{
	var type = 0;

	if ( is4G() == 1 )
		return;

	d = parseInt(f.ISP_3g.value, 10);
	if ( d == 0 ) type = 0;
	else if ( d >=1 && d <= 3 )
	{
		type = d;
	}
	else
	{
		d = d - 4;
		test = data[d].split("|");
		if ( test[3] == "E" ) type = 3;
		else if ( test[3] == "T" ) type = 1;
		else type = 2;
	}

  	switch ( type )
  	{
		case 0:
		default:
			HiddenDocumentId("nw_title");
			HiddenDocumentId("nw_chunicom");
			HiddenDocumentId("nw_chmobile");
			HiddenDocumentId("nw_chtele");
			break;
		case 1: // td-scdma
			
			ShowDocumentId("nw_title");
			HiddenDocumentId("nw_chtele");
			HiddenDocumentId("nw_chunicom");
			ShowDocumentId("nw_chmobile");
			break;
		case 2: // wcdma
			
			ShowDocumentId("nw_title");	
			HiddenDocumentId("nw_chtele");
			HiddenDocumentId("nw_chmobile");
			ShowDocumentId("nw_chunicom");
			break;
		case 3: // EVDO
			ShowDocumentId("nw_title");	
			HiddenDocumentId("nw_chunicom");
			HiddenDocumentId("nw_chmobile");
			ShowDocumentId("nw_chtele");
			break;			
	}
}

function selectISP(f)
{
	d = parseInt(f.ISP_3g.value, 10);
  	switch ( d )
  	{
		case 0:
			f.apn_name_3g.value = "";
			f.pin_code_3g.value = "";
			f.dial_number_3g.value = "";
			f.username_3g.value = "";
			f.password_3g.value = "";
			break;
		case 1: // td-scdma
			f.apn_name_3g.value = "cmnet";
			f.pin_code_3g.value = "";
			f.dial_number_3g.value = "*99***1#";
			f.username_3g.value = "";
			f.password_3g.value = "";
			
			break;
		case 2: // wcdma
			f.apn_name_3g.value = "3gnet";
			f.pin_code_3g.value = "";
			f.dial_number_3g.value = "*99#";
			f.username_3g.value = "";
			f.password_3g.value = "";
			
			break;
		case 3: // EVDO
			f.apn_name_3g.value = "";
			f.pin_code_3g.value = "";
			f.dial_number_3g.value = "#777";
			f.username_3g.value = "card";
			f.password_3g.value = "card";
			
			break;			

		default:
			d = d - 4;
			if ( d >= 0 && d < data.length )
			{	
				test = data[d].split("|");
				f.apn_name_3g.value = test[5];
				f.pin_code_3g.value = "";
				f.dial_number_3g.value = test[4];
				f.username_3g.value = test[1];
				f.password_3g.value = test[2];
			}
		}
		nwDisp(f);
}

function EnAS(f)
{
	if ( f.auto_sel.checked == true )
	{
		f.dial_number_3g.disabled = true;
		f.username_3g.disabled = true;
		f.password_3g.disabled = true;
		f.apn_name_3g.disabled = true;
		f.pin_code_3g.disabled = true;
		f.ISP_3g.disabled = true;
		
		if ( f.selectdail_uart1[0].checked == true )
		{
			if ( is4G ()==1 )
				ShowDocumentId("nw_userdefined");
			else
			{
				ShowDocumentId("nw_title");
				ShowDocumentId("nw_chunicom");
				ShowDocumentId("nw_chmobile");					
				ShowDocumentId("nw_chtele");
			}
		}
	}
	else
	{
		f.dial_number_3g.disabled = false;
		f.username_3g.disabled = false;
		f.password_3g.disabled = false;
		f.apn_name_3g.disabled = false;
		f.pin_code_3g.disabled = false;
		f.ISP_3g.disabled = false;
		if ( f.selectdail_uart1[0].checked == true )
		{
			nwDisp(f);
			if ( is4G()==1 )
				ShowDocumentId("nw_userdefined");
		}
			
	}
	
}

function EnUART1(f)
{
	if ( f.selectdail_uart1[0].checked == true )
	{		
		nwDisp(f);
		if ( is4G()==1 )
			ShowDocumentId("nw_userdefined");
	}
	else
	{
		if ( is4G()==1 )
			HiddenDocumentId("nw_userdefined");
		else
		{
			HiddenDocumentId("nw_title");
			HiddenDocumentId("nw_chunicom");
			HiddenDocumentId("nw_chmobile");					
			HiddenDocumentId("nw_chtele");
		}
	}
	
}


function init(f)
{

	var objSelect = f.ISP_3g; 
       
	var test = new Array();
	for(var n=0;n<data.length;n++)
	{ 
	 	test = data[n].split("|");

  	var objOption = new Option(test[0],n+4); 
		objSelect.options[objSelect.options.length] = objOption; 
	}
	
	cfg2Form(f);
	EnAS(f);
	if ( f.auto_sel.checked != true )
		nwDisp(f);

	if ( seleuart == "1" || is4G()==1 ) 
	{
		HiddenDocumentId("nw_title");
		HiddenDocumentId("nw_chunicom");
		HiddenDocumentId("nw_chmobile");
		HiddenDocumentId("nw_chtele");

		if ( is4G()==1 )
			ShowDocumentId("nw_userdefined");
	}
//	selectISP(f)
}
</SCRIPT>
</head>
<body onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=wan_proto value=5>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=wan_dns_enable value=1>
<input type=hidden name=auto_dial_3g>
<input type=hidden name=auto_sel3g>
<input type=hidden name=selectdail_uart>
<input type=hidden name=save_3g_networktype value=0>
<input type=hidden name=wan_check_mode value="<% nvram_get("wan_check_mode"); %>" >
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TBODY>
<TR><TD colspan=2 class=titleCell><class=blueTitle><B><script type="text/javascript">Capture(share.wanethernetwansetup)</script></B>

<TR class=textCell style="display:none"><TD><script type="text/javascript">Capture(share.selectdialdevice)</script><TD>

<input type=radio name=selectdail_uart1 value=0 onclick=EnUART1(this.form)> &nbsp;<script type="text/javascript">Capture(share.select3gdevice)</script> 
<input type=radio name=selectdail_uart1 value=1 onclick=EnUART1(this.form)> &nbsp;<script type="text/javascript">Capture(share.select2gdevice)</script> 
	

<TR class=textCell><TD><script type="text/javascript">Capture(share.autoselect)</script><TD><input name=auto_sel type=checkbox onclick=EnAS(this.form)>
&nbsp;&nbsp;<!--<script>
Capture(share.wanmonitordisconcheck);
if(document.frmSetup.wan_check_mode.value=="1")
	Capture("<b>"+share.enable+"</b>");
else
	Capture("<b>"+share.disable+"</b>");
</script>-->
<TR>
<TD class=textCell><script type="text/javascript">Capture(share.isp_3g_setup)</script><TD class=textCell  width=450>
<select name=ISP_3g onChange=selectISP(document.frmSetup);>
<option value=0><script type="text/javascript">Capture(share.isp_3g_userdefine)</script>
<option value=1><script type="text/javascript">Capture(share.isp_3g_china_mobile_td)</script>
<option value=2><script type="text/javascript">Capture(share.isp_3g_china_cugsm_wcdma)</script>
<option value=3><script type="text/javascript">Capture(share.isp_3g_china_telcom_evdo)</script>

</select>
<TR class=textCell><TD>APN<TD><input name=apn_name_3g size=25 maxlength=64 value="<% nvram_get("apn_name_3g"); %>">
<TR class=textCell><TD><script type="text/javascript">Capture(share.wan3gpincode)</script><TD><input name=pin_code_3g size=25 maxlength=64 value="<% nvram_get("pin_code_3g"); %>">
<TR class=textCell><TD><script type="text/javascript">Capture(share.wanethernetDialedNumber)</script><TD><input name=dial_number_3g size=25 maxlength=64 value="<% nvram_get("dial_number_3g"); %>">
<TR class=textCell><TD><script type="text/javascript">Capture(share.username)</script><TD><input name=username_3g size=25 maxlength=64 value="<% nvram_get("username_3g"); %>">
<TR class=textCell><TD><script type="text/javascript">Capture(share.passwd)</script><TD><input name=password_3g type=password value="<% nvram_get("password_3g"); %>" size=25 maxlength=64>
<TR class=textCell><TD><script type="text/javascript">Capture(share.pppdauth)</script><TD>
<input type=radio name=pppd_auth value=0 > &nbsp;<script type="text/javascript">Capture(share.pppdauto)</script> 
&nbsp;&nbsp;<input type=radio name=pppd_auth value=1 > &nbsp;<script type="text/javascript">Capture(share.pppdchap)</script> 
&nbsp;&nbsp;<input type=radio name=pppd_auth value=2 > &nbsp;<script type="text/javascript">Capture(share.pppdpap)</script>
<TR class=textCell><TD><script type="text/javascript">Capture(share.autodial)</script><TD><input name=auto_dial type=checkbox>
<TR class=textCell><TD><script type="text/javascript">Capture(share.dialfailed)</script><TD><input name=dial_3g_failed_total size=25 maxlength=4 value="<% nvram_get("dial_3g_failed_total"); %>">&nbsp;<script type="text/javascript">Capture(share.dialfailednote)</script>

<TR class=textCell><TD><script type="text/javascript">Capture(share.extendatcmd)</script><TD><input name=extend_atcmd size=25 maxlength=80>&nbsp;(<script type="text/javascript">Capture(share.extatcmdnote)</script>)

<TR class=textCell><TD><script type="text/javascript">Capture(share.wanethernetprimarydnsserver)</script><TD><input name=wan_dns1 size=25 maxlength=15>
<TR class=textCell><TD><script type="text/javascript">Capture(share.wanethernetsecondarydnsserver)</script><TD><input name=wan_dns2 size=25 maxlength=15>&nbsp;(<script type="text/javascript">Capture(share.wanethernetoption)</script>)

<TR class=textCell><TD>&nbsp;<TD>&nbsp;
	

<TR id="nw_title">
<TD colspan="2" class=titleCell><class=blueTitle><B><script type="text/javascript">Capture(share.network3gsele)</script></B></TD>
</TR>
  	   
<TR id="nw_chtele" class="textCell">
<TD class=textCell><script type="text/javascript">Capture(share.network3gevdosele)</script><TD class=textCell  width=450>
<select name=Network_ChinaTele>
<script>
	document.write('<option value=0>' + share.network3gctsele1 );
	document.write('<option value=1>' + share.network3gctsele2 );
	document.write('<option value=2>' + share.network3gctsele3 );
</script>
</select>
</td>
</tr>	 
</div>
	  	
<TR id="nw_chmobile" class="textCell">
<TD class=textCell><script type="text/javascript">Capture(share.network3gtdsele)</script><TD class=textCell  width=450>
<select name=Network_ChinaMobile>
<script>
	document.write('<option value=0>' + share.network3gtdsele1 );
	document.write('<option value=1>' + share.network3gtdsele2 );
	document.write('<option value=2>' + share.network3gtdsele3 );
	document.write('<option value=3>' + share.network3gtdsele4 );
</script>
</select>
</td>
</tr>	 


<TR id="nw_chunicom" class="textCell">
<TD class=textCell><script type="text/javascript">Capture(share.network3gwcsele)</script><TD class=textCell  width=450>
<select name=Network_ChinaUnicom>
<script>
	document.write('<option value=0>' + share.network3gwcsele1 );
	document.write('<option value=1>' + share.network3gwcsele2 );
	document.write('<option value=2>' + share.network3gwcsele3 );
	document.write('<option value=3>' + share.network3gwcsele4 );
</script>
</select>
</td>
</tr>	 


<TR id="nw_userdefined" style="display:none">
<TD class=textCell><script type="text/javascript">Capture(share.network3gnetworkselect)</script><TD class=textCell  width=450>
<select name=UserDefinedNetworkTypes>
<script>
//document.write('<option value=0>' + share.network3gnochange );
document.write('<option value=1>' + share.network3gauto );
document.write('<option value=7>' + share.network4gonly );
document.write('<option value=2>' + share.network3gwcdma );
document.write('<option value=4>' + share.network3g4gp );
/*document.write('<option value=3>' + share.network3gtdscdma );
document.write('<option value=4>' + share.network3gevdocdma );
document.write('<option value=5>' + share.network3ggsm );
document.write('<option value=6>' + share.network3gcdma );*/
</script>
</select>
</td>
</tr>	 

</TABLE>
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
