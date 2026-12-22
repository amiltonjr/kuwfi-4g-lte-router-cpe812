<html>
  <head>
    <% html_charset(); %><META HTTP-EQUIV=Pragma CONTENT=no-cache>
    <LINK rel=stylesheet type=text/css href=style.css>
<LINK href=globe.css type=text/css rel=stylesheet>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<script>
var origip = "<% nvram_get("lan_ipaddr"); %>"
var netip=origip.replace(/\d{1,3}$/,"");


var startIndex = 0;
var blackList = "<% black_ip_list(); %>";
//blackList = "192.168.16.121;00:40:3d:12:33:d9;wangwuzhi;20&192.168.16.122;00:40:3d:12:33:39;Max;20";
var blackArr = blackList.split('&');

function Capture(obj)
{
	document.write(obj);
}

function delBlack(i)
{
	var f = document.frmSetup;
	//alert(i);
	//alert(blackArr[i]);
	tmpstr = blackArr[i].split(';');
	f.del_black_all.value = 0;
	f.del_black_ipaddr.value = tmpstr[0];
	//alert(f.del_black_ipaddr.value);
	f.submit_button.value = "black_table";

	f.action.value = "Apply";

  f.submit();
}

function ShowTable()
{
	if (blackArr[0] == '')
		return;
	for(var i=0; i<(blackArr.length); i++)
	{
		var elem = blackArr[i].split(';');
		document.write("<tr><td><div align=center><input type=button value="+share.del+" onclick=delBlack("+i+")><td><div align=center>"+elem[0]+"<td><div align=center>"+elem[1]+"<td><div align=center>"+elem[2]+"<td><div align=center>"+elem[3]+"</tr>");
		
	}
}

function SubmitTable()
{
	var f = document.frmSetup;
	

	f.del_black_all.value = 1;
	f.submit_button.value = "black_table";

	f.action.value = "Apply";

  f.submit();
}

</script>
  </head>

<body>
<form name=frmSetup method=post action=apply.cgi>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=del_black_ipaddr>
<input type=hidden name=del_black_all>
<input type=hidden name=action value="Apply">		
<table align=center width=90%>
<tr align=right><td><INPUT class=actButton type=button id="refresh1" onclick=refresh(cPage)>&nbsp;
<INPUT class=actButton type=button id="close1" onclick=window.close()>&nbsp;
<input class=actButton type=button onclick=SubmitTable() id="delall">
<script type="text/javascript">document.getElementById("refresh1").value=share.sbuttonrefres;document.getElementById("close1").value=share.sbuttonclos;document.getElementById("delall").value=share.sbuttondelall</script>
</table>
<table align=center width=90%>

<tr class=titleCell>
	<td><div align=center><script type="text/javascript">Capture(share.opt)</script>
<td><div align=center><script type="text/javascript">Capture(share.ipaddr)</script>
<td><div align=center><script type="text/javascript">Capture(share.macaddress)</script>
<td><div align=center><script type="text/javascript">Capture(share.username)</script>
<td><div align=center><script type="text/javascript">Capture(share.blacktabremaintime)</script></tr>
<script>
ShowTable();
</script>
</table>

</form>

</body>
</html>
