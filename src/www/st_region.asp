<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
addCfg("time_zone", "TimeZone", <% nvram_get("time_zone"); %> );
addCfg("ntp_mode", "TimeServerEn", <% nvram_get("ntp_mode"); %> );
addCfg("ntp_server", "TimeServer", "<% nvram_get("ntp_server"); %>");

<% runtime_var(); %>

function init(f)
{
	var en=<% nvram_get("ntp_mode"); %>;
	
	cfg2Form(f);
	if( en == 0 )
	{
		f.ntp_server.disabled = true;
	}
	else
	{
		f.ntp_server.disabled = false;
	}
	
}

function submitF(f) 
{             
    if ( !scCheck(f.ntp_server,share.stregionnatser)) return ;

	f.submit_button.value = "st_region";
	f.action.value = "Apply";
  	f.submit();
}

</SCRIPT>
</HEAD>
<BODY  bgColor=#FFFFFF leftMargin=0 topMargin=0 MARGINWIDTH=0 MARGINHEIGHT=0 BORDER=0 onload=init(document.frmSetup)>
<SCRIPT language=JavaScript>

function OpenNTPServer()
{
	if(document.frmSetup.ntp_mode[0].checked == true)
	{
		document.frmSetup.ntp_server.disabled = true;
	}
	else
	{
		document.frmSetup.ntp_server.disabled = false;
	}
}

</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
	<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>

<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
<TBODY>
  	<TR>
  	  <TD colspan="2" class=titleCell><B><script type="text/javascript">Capture(share.stregionzonesetup)</script></B></TD>
  	  </TR>
   	<TR class="textCell">
   	  <TD><script type="text/javascript">Capture(share.stregiontimezone)</script></TD>
   	  <TD class=textCell><select name=time_zone SIZE=1>
        <OPTION VALUE=1>(GMT -12:00) Eniwetok, Kwajalein
        <OPTION VALUE=2>(GMT -11:00) Midway Island
        <OPTION VALUE=3>(GMT -11:00) Samoa
        <OPTION VALUE=4>(GMT -10:00) Hawaii
        <OPTION VALUE=5>(GMT -09:00) Alaska
        <OPTION VALUE=6>(GMT -08:00) Tijuana
        <OPTION VALUE=7>(GMT -08:00) US, Pacific Time
        <OPTION VALUE=8>(GMT -08:00) Canada, Pacific Time
        <OPTION VALUE=9>(GMT -07:00) Arizona
        <OPTION VALUE=10>(GMT -07:00) Canada, Mountain Time
        <OPTION VALUE=11>(GMT -07:00) US, Mountain Time
        <OPTION VALUE=12>(GMT -06:00) Canada, Central Time
        <OPTION VALUE=13>(GMT -06:00) US, Central Time
        <OPTION VALUE=14>(GMT -06:00) Mexico City
        <OPTION VALUE=15>(GMT -06:00) Saskatchewan
        <OPTION VALUE=16>(GMT -05:00) Bogota
        <OPTION VALUE=17>(GMT -05:00) Lima
        <OPTION VALUE=18>(GMT -05:00) Canada, Eastern Time
        <OPTION VALUE=19>(GMT -05:00) US, Eastern Time
        <OPTION VALUE=20>(GMT -05:00) Indiana (East)
        <OPTION VALUE=21>(GMT -04:00) Canada, Atlantic Time
        <OPTION VALUE=22>(GMT -04:00) La Paz
        <OPTION VALUE=23>(GMT -04:00) Caracas
        <OPTION VALUE=24>(GMT -03:30) Newfoundland
        <OPTION VALUE=25>(GMT -03:00) Buenos Aires, Georgetown
        <OPTION VALUE=26>(GMT -01:00) Cape Verde Island
        <OPTION VALUE=27>(GMT -01:00) Azores
        <OPTION VALUE=28>(GMT) Greenwich Mean Time
        <OPTION VALUE=29>(GMT +00:00) London, Edinburgh
        <OPTION VALUE=30>(GMT +00:00) Dublin
        <OPTION VALUE=31>(GMT +00:00) Lisbon
        <OPTION VALUE=32>(GMT +00:00) Monrovia
        <OPTION VALUE=33>(GMT +00:00) Casablanca
        <OPTION VALUE=34>(GMT +01:00) Amsterdam
        <OPTION VALUE=35>(GMT +01:00) Berlin
        <OPTION VALUE=36>(GMT +01:00) Brussels
        <OPTION VALUE=37>(GMT +01:00) Madrid
        <OPTION VALUE=38>(GMT +01:00) Paris
        <OPTION VALUE=39>(GMT +01:00) Prague
        <OPTION VALUE=40>(GMT +01:00) Rome
        <OPTION VALUE=41>(GMT +01:00) Stockholm
        <OPTION VALUE=42>(GMT +01:00) Vienna
        <OPTION VALUE=43>(GMT +01:00) Warsaw
        <OPTION VALUE=44>(GMT +02:00) Cairo
        <OPTION VALUE=45>(GMT +02:00) Harare
        <OPTION VALUE=46>(GMT +02:00) Athens
        <OPTION VALUE=47>(GMT +02:00) Helsinki
        <OPTION VALUE=48>(GMT +02:00) Istanbul
        <OPTION VALUE=49>(GMT +02:00) Israel
        <OPTION VALUE=50>(GMT +02:00) Eastern Europe (EET)
        <OPTION VALUE=51>(GMT +03:00) Nairobi
        <OPTION VALUE=52>(GMT +03:00) Baghdad
        <OPTION VALUE=53>(GMT +03:00) Kuwait
        <OPTION VALUE=54>(GMT +03:00) Riyadh
        <OPTION VALUE=55>(GMT +03:00) Moscow
        <OPTION VALUE=56>(GMT +03:30) Tehran
        <OPTION VALUE=57>(GMT +04:00) Abu Dhabi, Muscat, Kazan, Volgograd
        <OPTION VALUE=58>(GMT +04:00) Tbilisi
        <OPTION VALUE=59>(GMT +05:00) Karachi
        <OPTION VALUE=60>(GMT +05:00) Tashkent
        <OPTION VALUE=61>(GMT +05:00) Yekaterinburg
        <OPTION VALUE=62>(GMT +05:30) Kabul
        <OPTION VALUE=63>(GMT +05:30) Kolkata
        <OPTION VALUE=64>(GMT +05:30) Colombo
        <OPTION VALUE=65>(GMT +06:00) Almaty
        <OPTION VALUE=66>(GMT +07:00) Jakarta
        <OPTION VALUE=67>(GMT +07:00) Bangkok
        <OPTION VALUE=68>(GMT +08:00) Beijing
        <OPTION VALUE=69>(GMT +08:00) Hong Kong
        <OPTION VALUE=70>(GMT +08:00) Singapore
        <OPTION VALUE=71>(GMT +08:00) Taipei
        <OPTION VALUE=72>(GMT +08:00) Perth
        <OPTION VALUE=73>(GMT +09:00) Seoul
        <OPTION VALUE=74>(GMT +09:00) Tokyo
        <OPTION VALUE=75>(GMT +09:00) Yakutsk
        <OPTION VALUE=76>(GMT +09:30) Adelaide
        <OPTION VALUE=77>(GMT +09:30) Darwin
        <OPTION VALUE=78>(GMT +10:00) Vladivostok
        <OPTION VALUE=79>(GMT +10:00) Brisbane
        <OPTION VALUE=80>(GMT +10:00) Sydney, Melbourne
        <OPTION VALUE=81>(GMT +10:00) Hobart
        <OPTION VALUE=82>(GMT +10:00) Guam
        <OPTION VALUE=83>(GMT +10:00) Port Moresby
        <OPTION VALUE=84>(GMT +11:00) Magadan, Solomon Is., New Caledonia
        <OPTION VALUE=85>(GMT +12:00) Kamchatka
        <OPTION VALUE=86>(GMT +12:00) Auckland, Wellington
        <OPTION VALUE=87>(GMT +12:00) Fiji 
      </select></TD>
 	  </TR>
   	<TR class="textCell">
   	  <TD>&nbsp;</TD>
   	  <TD>&nbsp;</TD>
 	  </TR>
   	<TR>
      <TD colspan="2" class=titleCell ><B><script type="text/javascript">Capture(share.stregionnatsermana)</script></b></TD>
 	  </TR>
   	<TR class="textCell">
   	  <TD colspan="2"><input name=ntp_mode type="radio" value=0 onClick=OpenNTPServer()>
   	    <script type="text/javascript">Capture(share.stregiondefaulnat)</script></TD>
   	  </TR>
   	<TR class="textCell">
   	  <TD colspan="2"><input type="radio" name=ntp_mode value=1 onClick=OpenNTPServer()>
   	    <script type="text/javascript">Capture(share.stregionuseinputnat)</script></TD>
   	  </TR>
   	<TR class="textCell">
   	  <TD colspan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
   	    <input name="ntp_server" type="text" size="45" maxlength="60" disabled></TD>
   	  </TR>
</TBODY></TABLE>	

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
