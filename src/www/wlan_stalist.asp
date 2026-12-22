<HTML><HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

//var sta_List="00:26:BB:0C:8F:2F,1,0,0,7,20M,0,0;";
var sta_List = "<% cur_connected_sta(); %>";
var List_Array = sta_List.split(';');

<% runtime_var(); %>

function ShowStationList()
{
	var m="";
	
	
	if (List_Array[0] == '' || List_Array.length==0 )
		m += "<tr><td colspan=8 class=showtd>"+share.cannotfoundsta+" !!!</td></tr>";
	else
	{		
		for(var i=0; i<(List_Array.length); i++)
		{
			var elem = List_Array[i].split(',');
			//alert(elem.length);
			if ( elem.length < 8 ) continue;
			m += "<tr>";
			m += "<td class=showtd>" + elem[0] + "</td>";
			m += "<td class=showtd>" + elem[1] + "</td>";
			m += "<td class=showtd>" + elem[2] + "</td>";
			m += "<td class=showtd>" + elem[3] + "</td>";
			m += "<td class=showtd>" + elem[4] + "</td>";
			m += "<td class=showtd>" + elem[5] + "</td>";
			m += "<td class=showtd>" + elem[6] + "</td>";
			m += "<td class=showtd>" + elem[7] + "</td>";
			m += "</tr>";
		}
	}
	document.write(m);
}


function init(f)
{
	cfg2Form(f);
}

</SCRIPT>
</HEAD>
<body onload=init(document.frmSetup);>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>

<input type=hidden name=action value="Apply">		
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%><TR><TD class=titleCell colspan=2><b><script type="text/javascript">Capture(share.stationlist)</script></b>
<tr><td colspan=2>
	<TABLE cellSpacing=0 cellPadding=2 border=1 bordercolor=#EEEEEE width=100%>
		<tr>
    <td class=showtd_title>MAC Address</td>
    <td class=showtd_title>Aid</td>
    <td class=showtd_title>PSM</td>
    <td class=showtd_title>MimoPS</td>
    <td class=showtd_title>MCS</td>
    <td class=showtd_title>BW</td>
    <td class=showtd_title>SGI</td>
    <td class=showtd_title>STBC</td>
  	</tr>
  	<script>ShowStationList();</script>
	</TABLE>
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
