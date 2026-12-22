<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>

addCfg("PINGWAN","PASS1","<% nvram_get("block_wan_ping",1); %>");
addCfg("DISABLE_FIREWALL","Disable_firewall","<% nvram_get("firewall_enable"); %>");
//addCfg("PPPOEPASS","PASS2","<% nvram_get("pppoe_pass"); %>");
addCfg("PPTPPASS","PASS3","<% nvram_get("pptp_pass"); %>");
addCfg("IPSECPASS","PASS4","<% nvram_get("ipsec_pass"); %>");
addCfg("L2TPPASS","PASS5","<% nvram_get("l2tp_pass"); %>");
addCfg("DISABLEBT","PASS6","<% nvram_get("disable_bt"); %>");

addCfg("fixed_ttl","PASS7","<% nvram_get("fixed_ttl"); %>");
addCfg("DISABLETTL","PASS7","<% nvram_get("disable_ttl"); %>");

addCfg("DISABLEEMULE","PASS9","<% nvram_get("disable_emule"); %>");

//addCfg("connection_numbers", "Connection_Numbers", "<% nvram_get("connection_numbers"); %>");

<% runtime_var(); %>

function init(f){
	cfg2Form(f);

}

function submitF(){
	
	var f = document.frmSetup;

	if (f.PINGWAN.checked)
		f.block_wan_ping.value=1;
	else
		f.block_wan_ping.value=0;
	if (f.DISABLE_FIREWALL.checked)
		f.firewall_enable.value=1;
	else
		f.firewall_enable.value=0;
/*	
	if (f.PPPOEPASS.checked)
		f.pppoe_pass.value=1;
	else
		f.pppoe_pass.value=0;
*/		
	if (f.PPTPPASS.checked)
		f.pptp_pass.value=1;
	else
		f.pptp_pass.value=0;
		
	if (f.IPSECPASS.checked)
		f.ipsec_pass.value=1;
	else
		f.ipsec_pass.value=0;
	if (f.L2TPPASS.checked)
		f.l2tp_pass.value=1;
	else
		f.l2tp_pass.value=0;
	
	if (f.DISABLEBT.checked)
		f.disable_bt.value=1;
	else
		f.disable_bt.value=0;
		
	if (f.DISABLEEMULE.checked)
		f.disable_emule.value=1;
	else
		f.disable_emule.value=0;

	if (f.DISABLETTL.checked)
		f.disable_ttl.value=1;
	else
		f.disable_ttl.value=0;
		
		
	f.submit_button.value = "acl_firewall";
	f.action.value = "Apply";

	f.submit();
}


</SCRIPT>
</HEAD>
<BODY onload=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">		

<input type=hidden name=block_wan_ping value=>
<input type=hidden name=firewall_enable value=>
<!--<input type=hidden name=pppoe_pass value=>-->
<input type=hidden name=pptp_pass value=>
<input type=hidden name=ipsec_pass value=>

<input type=hidden name=l2tp_pass value=>
<input type=hidden name=disable_bt value=>
<input type=hidden name=disable_emule value=>
<input type=hidden name=disable_ttl value=>

<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
 <TABLE cellSpacing=1 cellPadding=0 border=0 width=100%>
          <TR valign=middle> 
          <TD colspan=3 class=titleCell><B><script type="text/javascript">Capture(share.aclfirewallfirewallsetup)</script></b>
         <!-- <TR class=textCell> 
            <TD height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewallconnectionnumbers)</script> 
            <td width=129>&nbsp; 
            <td width=145 valign=bottom> 
              <input type=text name=connection_numbers value=0 size=3 maxlength=3 onchange=NumberCheck(this)> -->
          <TR class=textCell> 
            <TD height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewallpreventwanping)</script> 
            <td width=129>&nbsp; <input type=hidden name=disable_emule value=>
            <td width=145 valign=bottom> 
              <input type=checkbox name=PINGWAN value=1>
          <TR class=textCell> 
            <TD height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewallenablefirewall)</script>
            <td>&nbsp; 
            <td width=145 valign=bottom> 
              <input type=checkbox name=DISABLE_FIREWALL value=1>

	   <TR class=textCell> 
            <TD height=20 valign=bottom>TTL
            <td><input name=fixed_ttl size=3 maxlength=3>
            <td width=145 valign=bottom> 
              <input type=checkbox name=DISABLETTL value=1>

	  <tr><td colspan=3><hr></td>
	   <tr class=textCell><td colspan=3><B><script type="text/javascript">Capture(share.attention)</script>:</B><script type="text/javascript">Capture(share.aclfirewallattentionmess)</script>!</td>
          <TR> 
            <TD colspan=3 class=titleCell><B><script type="text/javascript">Capture(share.aclfirewallpasssetup)</script></B>
      <!--
          <tr class=textCell> 
            <td height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewallPPPoE)</script> 
            <td>&nbsp;
            <td width=145 valign=bottom> 
              <input type=checkbox name=PPPOEPASS value=1> -->
          <TR class=textCell> 
            <TD height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewallPPTP)</script>
            <td>&nbsp; 
            <td width=145 valign=bottom> 
              <input type=checkbox name=PPTPPASS value=1>
          <TR class=textCell>
            <TD height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewallIPSec)</script> 
            <td>&nbsp; 
            <td width=145 valign=bottom> 
              <input type=checkbox name=IPSECPASS value=1>
          <tr class=textCell> 
            <td width=218 height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewallL2TP)</script> 
            <td>&nbsp; 
            <td width=145 valign=bottom> 
              <input type=checkbox name=L2TPPASS value=1>
          <TR > 
            <TD colspan="3" height=20 class=titleCell><B><script type="text/javascript">Capture(share.aclfirewallspecialsetup)</script></B>
          <TR class=textCell>
            <TD width=218 height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewalldisablebt)</script>
            <td>&nbsp;
            <td width=145 valign=bottom>
              <input type=checkbox name=DISABLEBT value=1>
           
          <input type=hidden name=DISABLEMSN value=1>    
         	<input type=hidden name=DISABLEQQ value=1>
         <!--   
          <TR class=textCell> 
            <TD width=218 height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewalldisablemsn)</script>
            <td>&nbsp;
            <td width=145 valign=bottom>
              <input type=checkbox name=DISABLEMSN value=1>
            
          <TR class=textCell> 
            <TD width=218 height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewalldisableqq)</script>
            <td>&nbsp; 
            <td width=145 valign=bottom> 
              <input type=checkbox name=DISABLEQQ value=1>
              -->
          <TR class=textCell> 
            <TD width=218 height=20 valign=bottom><script type="text/javascript">Capture(share.aclfirewalldisableemule)</script>
            <td>&nbsp; 
            <td width=145 valign=bottom> 
              <input type=checkbox name=DISABLEEMULE value=1>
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
