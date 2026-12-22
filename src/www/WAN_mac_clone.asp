<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
addCfg("WMAC", "wanMac","<% nvram_get("wan_def_hwaddr"); %>" );
addCfg("cloneEn","maccloneEn","<% nvram_get("mac_clone_enable"); %>");
var cln_en=<% nvram_get("mac_clone_enable"); %>;
var cln_MAC="<% show_http_clientmac(""); %>";
var wan_MAC="<% nvram_get("wan_hwaddr"); %>" ;

<% runtime_var(); %>

function init(f)
{
	var wm = "<% nvram_get("wan_def_hwaddr"); %>";

	if ( cln_en == 0 )
	{
		setCfg("WMAC",'00:00:00:00:00:00');
		f.MAC[0].checked = true;
	}
	
	if ( wm == cln_MAC && cln_en == 1 )
	{
		setCfg("WMAC",'00:00:00:00:00:00');
		f.MAC[1].checked = true;
	}
	
	if ( cln_en == 1 && wm != cln_MAC )
	{
		f.MAC[2].checked = true;
		f.WMAC[0].disabled = false;
		f.WMAC[1].disabled = false;
		f.WMAC[2].disabled = false;
		f.WMAC[3].disabled = false;
		f.WMAC[4].disabled = false;
		f.WMAC[5].disabled = false;
	}
	cfg2Form(f);
}

function submitF(f)
{
if ( f.MAC[2].checked == true )
	{
			f.mac_clone_enable.value=1;
    	if (!verifyMAC(f.WMAC,share.macaddressnospace)) return;
  }
  else if ( f.MAC[1].checked == true )
  {
    	f.mac_clone_enable.value=1;
    	decomMAC2(f.WMAC, cln_MAC, 1);
    		
   }
   else if ( f.MAC[0].checked == true )
    			f.mac_clone_enable.value=0;
    	
  f.wan_def_hwaddr.value=f.WMAC[0].value + ":" + f.WMAC[1].value + ":" + f.WMAC[2].value + ":" 
  		+ f.WMAC[3].value + ":" + f.WMAC[4].value + ":" + f.WMAC[5].value;
  
 
	f.submit_button.value = "WAN_mac_clone";
	f.action.value = "Apply";
  f.submit();
}
function SelectMac(f)
{
	if ( f.MAC[0].checked == true || f.MAC[1].checked == true )
	{
		f.WMAC[0].disabled = true;
		f.WMAC[1].disabled = true;
		f.WMAC[2].disabled = true;
		f.WMAC[3].disabled = true;
		f.WMAC[4].disabled = true;
		f.WMAC[5].disabled = true;
	}
	else if ( f.MAC[2].checked == true )
	{
		f.WMAC[0].disabled = false;
		f.WMAC[1].disabled = false;
		f.WMAC[2].disabled = false;
		f.WMAC[3].disabled = false;
		f.WMAC[4].disabled = false;
		f.WMAC[5].disabled = false;
	}
}

</SCRIPT>
</head>
<body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=wan_def_hwaddr value="">
<input type=hidden name=mac_clone_enable value="">
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=2><B><script type="text/javascript">Capture(share.wanmacclonewanmacclone)</script></B><TR><TD class=textCell colspan=2><script type="text/javascript">Capture(share.wanmacclonelongmess1)</script>.<BR><TR><TD class=textCell colspan=2>
&nbsp; &nbsp; &nbsp;
<SCRIPT>
		if ( cln_en == 0 )
		{
		     document.write ( "<INPUT type=radio value=1 name=MAC checked onclick=SelectMac(this.form)>"+share.wanmaccloneuseoldmac+" <B>(" + wan_MAC + ")</B><BR>" );
		     document.write ( "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" );
		     document.write ( "<INPUT type=radio value=2 name=MAC onclick=SelectMac(this.form) >"+share.wanmaccloneusepcmac+" <B>(" + cln_MAC + ")</B><BR>" );
		     document.write ( "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" );
		}
		else
		{
		     document.write ( "<INPUT type=radio value=1 name=MAC onclick=SelectMac(this.form)>"+share.wanmaccloneuseoldmac+" <B>(" + wan_MAC + ")</B><BR>" );
		     document.write ( "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" );
		     document.write ( "<INPUT type=radio value=2 name=MAC checked onclick=SelectMac(this.form)>"+share.wanmaccloneusepcmac+" <B>(" + cln_MAC + ")</B><BR>" );
		     document.write ( "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" );
		}
		</SCRIPT><INPUT type=radio value=3 name=MAC onclick=SelectMac(this.form)><script type="text/javascript">Capture(share.wanmaccloneusefollwmac)</script>:<BR>
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;
<INPUT DISABLED=TRUE type=text maxLength=2 size=2 name=WMAC onChange=macCheck41(this)>&nbsp;
<INPUT DISABLED=TRUE type=text maxLength=2 size=2 name=WMAC onChange=macCheck(this)>&nbsp;
<INPUT DISABLED=TRUE type=text maxLength=2 size=2 name=WMAC onChange=macCheck(this)>&nbsp;
<INPUT DISABLED=TRUE type=text maxLength=2 size=2 name=WMAC onChange=macCheck(this)>&nbsp;
<INPUT DISABLED=TRUE type=text maxLength=2 size=2 name=WMAC onChange=macCheck(this)>&nbsp;
<INPUT DISABLED=TRUE type=text maxLength=2 size=2 name=WMAC onChange=macCheck(this)>

<TR class='textCell'><TD colspan=3>&nbsp;<TR class='textCell'><TD colspan=3>&nbsp;</TABLE>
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
