<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<script language="JavaScript" src="js/v_tools.js"></script>

<SCRIPT>
<% runtime_var(); %>
</SCRIPT></head><body>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
	<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">	
<input type=hidden name=ddos_syn_enable>
<input type=hidden name=ddos_udp_enable>
<input type=hidden name=ddos_icmp_enable>
<input type=hidden name=ddos_ip_option>
<input type=hidden name=ddos_land>
<input type=hidden name=ddos_tear_drop>
<input type=hidden name=ddos_smurf>
<input type=hidden name=ddos_ping>
<input type=hidden name=ddos_icmp_fragment>
<input type=hidden name=ddos_syn_fragment>
<input type=hidden name=ddos_unknown_protocol>
<input type=hidden name=ddos_fraggle_attack>
<input type=hidden name=arpspoofp_enable>
<input type=hidden name=block_srcip_attack_enable>

<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<table width="100%" class="adminform" border="0" cellpadding="4" cellspacing="1">
	<TR><TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(share.aclhackerpreventDoSattack)</script></B>
    <tr>
      <td width="100%" colspan="2">
        <input onClick="clkChg(this)" value="0" type="radio" name="firewall_dos_enable"><script type="text/javascript">Capture(share.disable)</script>
 	<input onClick="clkChg(this)" value="1" type="radio" name="firewall_dos_enable"><script type="text/javascript">Capture(share.enable)</script></td>
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input onClick="clkChg(this)" value="1" type="checkbox" name="syn_enable"><script type="text/javascript">Capture(share.aclhackerpreventSYNattack)</script> : 
      </td>
      <td width="24%">
       <script type="text/javascript">Capture(share.aclhackerthreshold)</script>: <input size="5" value='' type="text" name="ddos_syn_threshold"> <script type="text/javascript">Capture(share.aclhackerpackagepersec)</script>  
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input onClick="clkChg(this)" value="1" type="checkbox" name="udp_enable"><script type="text/javascript">Capture(share.aclhackerpreventUDPattack)</script> : 
      </td>
      <td width="24%">
        <script type="text/javascript">Capture(share.aclhackerthreshold)</script>: <input size="5" value='' type="text" name="ddos_udp_threshold"> <script type="text/javascript">Capture(share.aclhackerpackagepersec)</script>
      </td>
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input onClick="clkChg(this)" value="1" type="checkbox" name="icmp_enable"><script type="text/javascript">Capture(share.aclhackerpreventICMPattack)</script> : 
      </td>
      <td width="24%">
        <script type="text/javascript">Capture(share.aclhackerthreshold)</script>: <input size="5" value='' type="text" name="ddos_icmp_threshold"> <script type="text/javascript">Capture(share.aclhackerpackagepersec)</script>        
      </td>
    </tr>
    
    <tr>
      <td width="25%">
        <input value="1" type="checkbox" name="ip_option"><script type="text/javascript">Capture(share.aclhackerpreventipopt)</script>
      </td>
    
    <tr>
      <td width="25%">
        <input value="1" type="checkbox" name="land"><script type="text/javascript">Capture(share.aclhackerpreventLandattack)</script>
      </td>
	<tr>
      <td width="25%">
        <input value="1" type="checkbox" name="tear_drop"><script type="text/javascript">Capture(share.aclhackerpreventTearattack)</script>
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input value="1" type="checkbox" name="smurf"><script type="text/javascript">Capture(share.aclhackerpreventSmurfattack)</script>
      </td>
	<tr>
      <td width="25%">
        <input value="1" type="checkbox" name="ping"><script type="text/javascript">Capture(share.aclhackerpreventPingattack)</script>
      </td>
    </tr>
   
    <tr>
      <td width="25%">
        <input value="1" type="checkbox" name="icmp_fragment"><script type="text/javascript">Capture(share.aclhackerpreventICMPchip)</script>
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input value="1" type="checkbox" name="syn_fragment"><script type="text/javascript">Capture(share.aclhackerpreventSYNchip)</script>
      </td>
	<tr>
      <td width="25%">
        <input value="1" type="checkbox" name="unknown_protocol"><script type="text/javascript">Capture(share.aclhackerpreventunknownproto)</script>
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input value="1" type="checkbox" name="fraggle_attack"><script type="text/javascript">Capture(share.aclhackerpreventFraggleAttack)</script>
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input value="1" type="checkbox" name="srcip_attack"><script type="text/javascript">Capture(share.aclhackerpreventsourceipcheat)</script>
      </td>
    </tr>
    <tr>
      <td width="25%">
        <input value="0" type="checkbox" name="Arpspoofp"><script type="text/javascript">Capture(share.aclhackerpreventarpcheat)</script>
      </td>
    	<td>&nbsp;&nbsp;<script type="text/javascript">Capture(share.aclhackerinterval)</script>:&nbsp;&nbsp;
      		<select name=arp_interval>
					    <option value=1000000>1<script type="text/javascript">Capture(share.seconds)</script> 
					    <option value=100000>0.1 <script type="text/javascript">Capture(share.seconds)</script> 
					    <option value=200000>0.2 <script type="text/javascript">Capture(share.seconds)</script>
					    <option value=300000>0.3 <script type="text/javascript">Capture(share.seconds)</script>
					    <option value=400000>0.4 <script type="text/javascript">Capture(share.seconds)</script>
					    <option value=500000>0.5 <script type="text/javascript">Capture(share.seconds)</script>
					    <option value=600000>0.6 <script type="text/javascript">Capture(share.seconds)</script>
					    <option value=700000>0.7 <script type="text/javascript">Capture(share.seconds)</script>
					    <option value=800000>0.8 <script type="text/javascript">Capture(share.seconds)</script>
					    <option value=900000>0.9 <script type="text/javascript">Capture(share.seconds)</script>		
			</select>
		 </td>
    </tr>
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

var arp_interval = <% nvram_get("arp_interval"); %>;


var f = document.frmSetup;
initParameter();

function initParameter()
{
	addCfg('firewall_dos_enable','firewall_dos_enable', '<% nvram_get( "firewall_dos_enable" ); %>');
	addCfg('syn_enable','ddos_syn_enable', '<% nvram_get( "ddos_syn_enable" ); %>');
	addCfg('udp_enable','ddos_udp_enable', '<% nvram_get( "ddos_udp_enable" ); %>');
	addCfg('icmp_enable','ddos_icmp_enable', '<% nvram_get( "ddos_icmp_enable" ); %>');
	
	addCfg('ip_option','ddos_ip_option', '<% nvram_get( "ddos_ip_option" ); %>');

	addCfg('land','ddos_land', '<% nvram_get( "ddos_land" ); %>');
	addCfg('tear_drop','ddos_tear_drop', '<% nvram_get( "ddos_tear_drop" ); %>');
	addCfg('smurf','ddos_smurf', '<% nvram_get( "ddos_smurf" ); %>');
	addCfg('ping','ddos_ping', '<% nvram_get( "ddos_ping" ); %>');

	addCfg('icmp_fragment','ddos_icmp_fragment', '<% nvram_get( "ddos_icmp_fragment" ); %>');
	addCfg('syn_fragment','ddos_syn_fragment', '<% nvram_get( "ddos_syn_fragment" ); %>');
	addCfg('unknown_protocol','ddos_unknown_protocol', '<% nvram_get( "ddos_unknown_protocol" ); %>');
	addCfg('fraggle_attack','ddos_fraggle_attack', '<% nvram_get( "ddos_fraggle_attack" ); %>');
	addCfg('srcip_attack', 'srcip attack', '<% nvram_get("block_srcip_attack_enable"); %>');
	
        addCfg('ddos_icmp_threshold','ddos_icmp_threshold', '<% nvram_get( "ddos_icmp_threshold" ); %>');
        addCfg('ddos_udp_threshold','ddos_udp_threshold', '<% nvram_get( "ddos_udp_threshold" ); %>');
        addCfg('ddos_syn_threshold','ddos_syn_threshold', '<% nvram_get( "ddos_syn_threshold" ); %>');
        addCfg('Arpspoofp', 'Arpspoofp', '<% nvram_get("arpspoofp_enable"); %>');
        addCfg('arp_interval', 'arp_interval', '<% nvram_get("arp_interval"); %>');

        cfg2Form(f);

	if(getVleFromElmt(f.firewall_dos_enable[0], 0)=='0'){
        	clkChg(f.firewall_dos_enable[0]);
	}
	if(getVleFromElmt(f.firewall_dos_enable[0], 0)=='1'){
		clkChg(f.firewall_dos_enable[0]);
		clkChg(f.syn_enable);
		clkChg(f.udp_enable);
		clkChg(f.icmp_enable);

	}
	setVle2Elmt(f.arp_interval, arp_interval, 0);
}
function CheckFloodValue(name, obj1) {
 
   if (isNaN(obj1.value)) 
   {
   	alert(name+TR(share.aclhackeralercriticaldigit+"£¡"));
   	return false;
   }
   if ((0+obj1.value) < 50) 
   {
   	alert(name+TR(share.aclhackeralercritical50+"£¡"));
   	return false;
   }
   
 
   return true;
}
function submitF()
{
   //cpntCtrl(1, f, f[2], 16);
   var f = document.frmSetup;
   
   if (f.firewall_dos_enable[1].checked == true && f.syn_enable.checked == true) 
   {
   	if (!CheckFloodValue("SYN", f.ddos_syn_threshold)) 
   		return;
   }
   if (f.firewall_dos_enable[1].checked == true && f.udp_enable.checked == true) 
   {
   	if (!CheckFloodValue("UDP", f.ddos_udp_threshold)) 
   		return;
   }
   if (f.firewall_dos_enable[1].checked == true && f.icmp_enable.checked == true) 
   {
   	if (!CheckFloodValue("ICMP", f.ddos_icmp_threshold)) 
   		return;
   }
   
  if (f.syn_enable.checked)
  	f.ddos_syn_enable.value=1;
  else
  	f.ddos_syn_enable.value=0;
  	
  if (f.udp_enable.checked)
  	f.ddos_udp_enable.value=1;
  else
  	f.ddos_udp_enable.value=0;
  	
	if (f.icmp_enable.checked)
		f.ddos_icmp_enable.value=1;
	else
		f.ddos_icmp_enable.value=0;
		
	if (f.ip_option.checked)
		f.ddos_ip_option.value=1;
	else
		f.ddos_ip_option.value=0;
	
	if (f.land.checked)
		f.ddos_land.value=1;
	else
		f.ddos_land.value=0;
	
	if (f.tear_drop.checked)
		f.ddos_tear_drop.value=1;
	else
		f.ddos_tear_drop.value=0;
			
	if (f.smurf.checked)
		f.ddos_smurf.value=1;
	else
		f.ddos_smurf.value=0;
		
	if (f.ping.checked)
		f.ddos_ping.value=1;
	else
		f.ddos_ping.value=0;
		
	if (f.icmp_fragment.checked)
		f.ddos_icmp_fragment.value=1;
	else
		f.ddos_icmp_fragment.value=0;
	
	if (f.syn_fragment.checked)
		f.ddos_syn_fragment.value=1;
	else
		f.ddos_syn_fragment.value=0;
		
	if (f.unknown_protocol.checked)
		f.ddos_unknown_protocol.value=1;
	else
		f.ddos_unknown_protocol.value=0;
		
	if (f.fraggle_attack.checked)
		f.ddos_fraggle_attack.value=1;
	else
		f.ddos_fraggle_attack.value=0;
	if (f.srcip_attack.checked)
		f.block_srcip_attack_enable.value = 1;
	else
		f.block_srcip_attack_enable.value = 0;
		
	if (f.Arpspoofp.checked)
		f.arpspoofp_enable.value=1;
	else
		f.arpspoofp_enable.value=0;
		
	
  f.submit_button.value = "acl_hacker";

	f.action.value = "Apply";

  f.submit();
}

function clkChg(_elmt)
{
    f = document.frmSetup;
	var elmt = _elmt;
	switch(elmt.name){
    		case 'firewall_dos_enable':
    			//cpntCtrl(parseInt(getVleFromElmt(f.firewall_dos_enable[0], 0)), f, f[3],17);
			if(parseInt(getVleFromElmt(f.firewall_dos_enable[0], 0)) == 1){
    			cpntCtrl(parseInt(getVleFromElmt(f.syn_enable, 0)), f, f[getIdxOfForm(f.syn_enable)+1], 1);
    			cpntCtrl(parseInt(getVleFromElmt(f.udp_enable, 0)), f, f[getIdxOfForm(f.udp_enable)+1], 1);
    			cpntCtrl(parseInt(getVleFromElmt(f.icmp_enable, 0)), f, f[getIdxOfForm(f.icmp_enable)+1], 1);
    		
			}
    			break;
    		case 'syn_enable':
    		case 'udp_enable':
    		case 'icmp_enable':
    			cpntCtrl(parseInt(getVleFromElmt(elmt, 0)), f, f[getIdxOfForm(elmt)+1], 1);
    			break;
    		
    }
}

</script>
</BODY></HTML>
