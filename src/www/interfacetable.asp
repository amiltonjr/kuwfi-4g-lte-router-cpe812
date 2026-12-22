<HTML><HEAD>
<% html_charset(); %>
<LINK rel=stylesheet type=text/css href=style.css>

<BODY>
<table width=600 height="20"	border="0" cellpadding="0" cellspacing="0">
<tr>
<td class="style21">
	<table width=600  border="0" cellpadding="0" cellspacing="1">
		<tr bgcolor="ffffff">
		<script>
			var titles1=new Array(7);
			titles1[0]="ID";
			titles1[1]=share.intertabinter;
			titles1[2]=share.intertabcharnum;
			titles1[3]=share.intertabdatapa;
			titles1[4]=share.intertabbroadpa;
			titles1[5]=share.intertabbroadpa+"/"+share.intertabdatapa;
			titles1[6]=share.intertaberrpa;
			titles1[7]=share.intertababandonpa;
			
			for (var i=0;i<8;i++) {
				document.write('<td height="20" align="center"><strong><font color="">'+titles1[i]+'</font></strong></td>');
			}
		document.write('</tr>');
		
	  var landata = "<% laninterface_data(); %>";
	  var wandata = "<% waninterface_data(); %>";
		
		landataarray = landata.split(":");
		wandataarray = wandata.split(":");
		var broadrate = landataarray[7]/landataarray[1];
		if (landataarray[1] > 0)
			broadrate = (Math.round(broadrate*100)/100) * 100;
		else
			broadrate = 0
		//bytes packets errs drop fifo frame compressed multicast|bytes packets errs drop fifo colls carrier compressed
		//136925:1217:0:0:0:0:0:0:                                650635:902:0:0:0:0:0:0
		document.write('	<tr class="style18">');
		document.write('<td height="20" align="center">0</td>');
		document.write('<td height="20" align="center">LAN/In</td>');
		document.write('<td height="20" align="center">'+landataarray[0]+'</td>');
		document.write('<td height="20" align="center">'+landataarray[1]+'</td>');
		document.write('<td height="20" align="center">'+landataarray[7]+'</td>');
		document.write('<td height="20" align="center">'+broadrate+'%</td>');
		document.write('<td height="20" align="center">'+landataarray[2]+'</td>');
		document.write('<td height="20" align="center">'+landataarray[3]+'</td>');
		document.write('</tr>');
		document.write('	<tr class="style19">');
		document.write('<td height="20" align="center">0</td>');
		document.write('<td height="20" align="center">LAN/Out</td>');
		document.write('<td height="20" align="center">'+landataarray[8]+'</td>');
		document.write('<td height="20" align="center">'+landataarray[9]+'</td>');
		document.write('<td height="20" align="center">'+landataarray[7]+'</td>');
		document.write('<td height="20" align="center">'+broadrate+'%</td>');
		document.write('<td height="20" align="center">'+landataarray[10]+'</td>');
		document.write('<td height="20" align="center">'+landataarray[11]+'</td>');
		document.write('</tr>');
		var wan_broadrate = wandataarray[7]/wandataarray[1];
		if (wandataarray[1] > 1)
			wan_broadrate = (Math.round(wan_broadrate*100)/100) * 100;
		else
			wan_broadrate = 0;
		document.write('	<tr class="style18">');
		document.write('<td height="20" align="center">1</td>');
		document.write('<td height="20" align="center">WAN/In</td>');
		document.write('<td height="20" align="center">'+wandataarray[0]+'</td>');
		document.write('<td height="20" align="center">'+wandataarray[1]+'</td>');
		document.write('<td height="20" align="center">'+wandataarray[2]+'</td>');
		document.write('<td height="20" align="center">'+wan_broadrate+'%</td>');
		document.write('<td height="20" align="center">'+wandataarray[2]+'</td>');
		document.write('<td height="20" align="center">'+wandataarray[3]+'</td>');
		document.write('</tr>');
		document.write('	<tr class="style19">');
				document.write('<td height="20" align="center">1</td>');
		document.write('<td height="20" align="center">WAN/Out</td>');
		document.write('<td height="20" align="center">'+wandataarray[8]+'</td>');
		document.write('<td height="20" align="center">'+wandataarray[9]+'</td>');
		document.write('<td height="20" align="center">'+wandataarray[7]+'</td>');
		document.write('<td height="20" align="center">'+wan_broadrate+'%</td>');
		document.write('<td height="20" align="center">'+wandataarray[10]+'</td>');
		document.write('<td height="20" align="center">'+wandataarray[11]+'</td>');

var row = 0;
	for (var iii = 0; iii < 17; iii++)
	{
			if (row == 0)
			{
				document.write('	<tr class="style18">');
				row = 1;
			}
			else
			{
				document.write('	<tr class="style19">');
				row = 0;
			}
			for (var j = 0; j < 8; j++)
				document.write('<td height="20" align="center"></td>');
			document.write('</tr>');
			
	}

		</script>
	 
	 
	</table>

</td>
</tr>

</table>

</BODY></HTML>
