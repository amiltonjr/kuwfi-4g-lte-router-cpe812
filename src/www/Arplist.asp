<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
var arpList=new Array(
<% arplist(""); %>
);

<% runtime_var(); %>

function showList()
{
	var nn;
	var m='';
	m+='<tr><td colspan=4 align=right>';
	m+='</td></tr><tr class=item1 align=left height=30>';
	//m+='<TD class=titleCell>&nbsp;</TD>';
	m+='<td class=titleCell>'+share.ipaddr+'</td>';
	m+='<td class=titleCell>'+share.macaddress+'</td>';
	m+='</tr>';
	for (i=0;i<arpList.length;i++) {
		var s=arpList[i].split(";");
		if (s.length!=2) break;
		
		m+='<tr class=value1>';
		m+='<td align=left>'+s[0]+'</td>';
		m+='<td align=left>'+s[1]+'</td>';
		m+='</tr>';         	
	}
	document.write( m );
}

</SCRIPT>
</HEAD>
<body>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE width=100% cellSpacing=0 cellPadding=1 border=0><TR><TD class=titleCell colspan=4><B><script type="text/javascript">Capture(share.arplisttitle)</script></b>

<SCRIPT>showList();</SCRIPT>
</TABLE>
	

<SCRIPT>
DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script> 
</BODY></HTML>
