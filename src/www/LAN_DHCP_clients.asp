<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>
var dhcpList=new Array(
<% dumpleases(""); %>
);

<% runtime_var(); %>

function dhcprelease(k)
{
	var f = document.frmSetup;
	//var s=decomList(dhcpList[k],5,0,";")+";"+decomList(dhcpList[k],5,1,";")+";"+decomList(dhcpList[k],5,2,";")+";8;"+decomList(dhcpList[k],5,4,";");
	//dhcpList[k]=s;
	//f.elements['list'+(k+1)].value=s;
	s = "DelDHCPLease="+decomList(dhcpList[k],5,2,";");
	addFormElm('SET0', s);
	addFormElm('nowait',1);
	subForm(f,'/goform/aspForm','DHCP',cPage);
}

function showList()
{
	var nn;
	var m='';
	m+='<tr><td colspan=4 align=right>';
	m+='</td></tr><tr class=item1 align=center height=30>';
	//m+='<TD class=titleCell>&nbsp;</TD>';
	m+='<td class=titleCell>'+share.ipaddr+'</td>';
	m+='<td class=titleCell>'+share.hostname+'</td>';
	m+='<td class=titleCell>'+share.macaddress+'</td>';
	m+='</tr>';
	for (i=0;i<dhcpList.length;i++) {
		var s=dhcpList[i].split(";");
		if (s.length!=5) break;
		
		if ( s[4] =="0" ) continue;
		nn="";
		for(j=0; j<s[0].length;j++ )
		{
			nn += s[0].charAt(j);
			if ( j == 14 ) break;
		}
		m+='<tr class=value1 align=center>';
		//m+='<TD class=textCell><INPUT type=button class=smallbutton value=ÊÍ·Å onclick=dhcprelease('+i+') ' + (s[3]=="3" ? "DISABLED=TRUE":"") + '></TD>';
		m+='<input type=hidden name=list'+(i+1)+' value='+dhcpList[i]+'>';
		m+='<td class=textCell>'+s[1]+'</td>';
		m+='<td class=textCell>'+nn+'</td>';
		m+='<td class=textCell>'+s[2]+'</td>';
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
	
<TABLE width=100% cellSpacing=0 cellPadding=1 border=0><TR><TD class=titleCell colspan=4><B><script type="text/javascript">Capture(share.landhcpclients)</script></b>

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
