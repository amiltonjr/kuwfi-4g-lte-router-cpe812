<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>
<% runtime_var(); %>

function selectRecord(f)
{
	f.port_list.disabled = false;
	f.nat_show_param.disabled = false;
	
	if (f.nat_show_record.value != '2')
		f.port_list.disabled = true;
	if (f.nat_show_record.value == '0')
		f.nat_show_param.disabled = true;
		
}

function selectPort(f)
{
	if (f.nat_show_record.value != '2')
		return;
	
	f.nat_show_param.value = f.port_list.value;
}

function searchNat(f)
{
	if (f.nat_show_record.value == '1')
		if (!verifyIP2(f.nat_show_param,share.ipaddrnospace)) return ;
	if (f.nat_show_record.value == '2')
	{
		var d = Number(f.nat_show_param.value);
		if (d < 1 || d > 65535)
		{
			alert(share.statusnatalerinvalport);
			return;
		}
	}
	f.submit_type.value = "natinfo";
	f.submit_button.value = "natinfo";
	f.change_action.value = "gozila_cgi";
  f.submit();  
}
function init()
{
 
  menuFix();
if(sele_3g=="5")
show_sig_pic("pic",signalstrength);

}

function refresh()
{
	location="natinfo.asp";
}
</SCRIPT></head><body onLoad="init()">
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<table width="100%" height=300 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
<input type=hidden name=submit_button value="">
<input type=hidden name=submit_type>
<input type=hidden name=change_action>
<input type=hidden name=action value="Apply">


<TABLE align=center width=100% border=0>
<TR><td colspan=3 align=right>
<SCRIPT>
document.write("<INPUT class=mainbutton type=button  value="+share.sbuttonrefres+" onclick=refresh()>");
</SCRIPT>
<TR><TD colSpan=3 height=1><hr>
<TR>
	<TD class=titleCell colspan=3><B><script type="text/javascript">Capture(share.statusnatnatstatisticalinfolist)</script></b>

<TR><TD class=textCell width=200>
	<TD class=textCell><script type="text/javascript">Capture(share.statusnatsearchcondition)</script>
    <TD class=textCell width=250>
	<select name=nat_show_record onclick=selectRecord(this.form)>
		<option vlaue=11></option>
		<option value=0><script type="text/javascript">Capture(share.statusnatallrecords)</script></option>									
	  <option value=1><script type="text/javascript">Capture(share.insidenetaddr)</script></option>
	  <option value=2><script type="text/javascript">Capture(share.outsidenetport)</script></option>
	  <!--<option value=3>WAN接口</option>
	  <option value=4>WAN2接口</option>-->
	</select>
<TR><TD class=textCell width=200>	
	<TD class=textCell><script type="text/javascript">Capture(share.statusnatsearchparameter)</script>
    <TD class=textCell width=250><input type=text name=nat_show_param size=14 disabled>
<TR><TD class=textCell width=200>	
	<TD class=textCell><script type="text/javascript">Capture(share.statusnatcommonport)</script>
    <TD class=textCell width=250><select name=port_list onclick=selectPort(this.form) disabled>
			<option value=80>80(www)</option>
		  <option value=21>21(ftp)</option>

		  <option value=21>23(telnet)</option>
		  <option value=110>110(pop3)</option>
		  <option value=23>23(telnet)</option>
		  <option value=53>53(dns)</option>
		  <option value=25>25(smtp)</option>
		  <option value=1720>1720(voip)</option>

		  <option value=1723>1723(pptp)</option>
		  <option value=1863>1863(msn)</option>
		  <option value=7000>7000(cq)</option>
		  <option value=7100>7100(cq)</option>
		  <option value=7200>7200(cq)</option>
		  <option value=67>67(dhcp)</option>

		  <option value=68>68(dhcp)</option>
		  <option value=68>69(tftp)</option>
		  <option value=1701>1701(l2tp)</option>
		  <option value=4000>4000(qq)</option>
		  <option value=8000>8000(qq)</option>
		</select>
<TR>
	<TD class=textCell width=200><TD class=textCell>
    <TD class=textCell align=left width=250><p>&nbsp;</p><p><input type=button name=start_search class=mainbutton id="natserch" onclick=searchNat(this.form)>
<script type="text/javascript">document.getElementById("natserch").value=share.sbuttonsearc;</script>

<TR><TD colspan=3><B><script type="text/javascript">Capture(share.statusnatsearchlist)</script>
 
<IFRAME valign=top name=frame12 align=middle marginWidth=1 
                  marginHeight=1 src="nattable.asp" frameBorder=0 
                  width=605 height=585 overflow-y:hidden></IFRAME>

</TABLE>
</td>
</tr>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
