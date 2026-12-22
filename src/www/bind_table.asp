<html>
  <head>
    <% html_charset(); %><META HTTP-EQUIV=Pragma CONTENT=no-cache>
    <LINK rel=stylesheet type=text/css href=style.css>
<LINK href=globe.css type=text/css rel=stylesheet>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<script>
var origip = "<% nvram_get("lan_ipaddr"); %>"
var netip=origip.replace(/\d{1,3}$/,"");

//var ipmacList= "234;00:11:22:33:44:55;;true&18;00:11:22:33:44:56;TomµÄPC;false";
var startIndex = 0;
var ipmacList = "<% new_ip_list(); %>";
var ipmacArr = ipmacList.split('&');


function ShowTable()
{
	if (ipmacArr[0] == '')
		return;
	for(var i=0; i<(ipmacArr.length); i++)
	{
		var elem = ipmacArr[i].split(';');
		document.write("<tr><td>"+elem[0]+"<td>"+elem[1]+"<td><input name=content"+i+" value="+elem[2]+">"+"<td align=center><input type=checkbox name=check"+i+" "+(elem[3]=='true'?'checked':'')+">"+"</tr>");
		
		addCfg("ML"+(i+startIndex), "dhcpstatic"+(i+startIndex), ipmacArr[i]);
	}
}
function SelectAll()
{
	if (ipmacArr[0] == '')
		return;
	for(var i=0; i<ipmacArr.length; i++)
	{
		eval("document.frmSetup.check"+i+".checked = true");
	}
}
function SubmitTable()
{
	var f = document.frmSetup;
	
	f.inport_ipmaclist.value = "";
	if (ipmacArr[0] == '')
		return;
	for(var i=0; i<(ipmacArr.length); i++)
	{
		var elem = ipmacArr[i].split(';');
		//setCfg("ML"+(i+startIndex), elem[0]+";"+elem[1]+";"+eval("F.content"+i+".value")+";"+eval("F.check"+i+".checked"));
		if (eval("f.check"+i+".checked"))
			f.inport_ipmaclist.value += elem[0]+";"+elem[1]+";"+eval("f.content"+i+".value")+";" + "1" + "#"
	}
	

	f.submit_button.value = "bind_table";
	f.change_action.value = "redirect";
	f.action.value = "Apply";

  f.submit();
}

</script>
  </head>

<body>
<form name=frmSetup method=post action=apply.cgi>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=inport_ipmaclist>
<input type=hidden name=action value="Apply">		
<table align=center width=90%>
<tr align=right><td><INPUT class=actButton type=button id="refresh1" onclick=refresh(cPage)>&nbsp;<INPUT class=actButton type=button id="close1" onclick=window.close()>&nbsp;<input class=actButton type=button onclick=SelectAll() id="selecall">&nbsp;<input class=actButton type=button onclick=SubmitTable() id="apply1"><script type="text/javascript">document.getElementById("refresh1").value=share.sbuttonrefres;document.getElementById("close1").value=share.sbuttonclos;document.getElementById("selecall").value=share.sbuttonselectall;document.getElementById("apply1").value=share.sbuttonapply</script>
</table>
<table align=center width=90%>
<% same_mac_list(); %>
<tr class=titleCell><td><script type="text/javascript">document.write(share.ipaddr)</script><td><script type="text/javascript">document.write(share.macaddress)</script><td><script type="text/javascript">document.write(share.notes)</script><td align=center><script type="text/javascript">document.write(share.bindtabind)</script></tr>
<script>
ShowTable();
</script>
</table>

</form>

</body>
</html>
