<HTML><HEAD><TITLE></TITLE>
<% html_charset(); %>
</HEAD>
<LINK rel=stylesheet type=text/css href=style.css>

<BODY>
<script>
	
	var pageline = 25;
		
	var usernames = new Array();
		var lanips = new Array();
		var download = new Array();
		var upload = new Array();
		var downhistory = new Array();
		var uphistory = new Array();

		
		
		<% show_rateinfo_list(); %>;
		
		if (totalpages < 1)
			totalpages = 1;
		var row = 0;
		var current_page = 1;
		
		var end = pageline;
	
	//totalusers
//totalpages		

function showListHead(page)
{
	var m = '<tr class=style19><td><font size=2>&nbsp;&nbsp;&nbsp;&nbsp;' + page + '/' + totalpages + '&nbsp;&nbsp;&nbsp;&nbsp;';
			if (totalpages > 1 && page != 1)
				m += '<a href=javascript:void(0); onClick=show_list(1)>'+share.firstpage+'</a>&nbsp;&nbsp;&nbsp;&nbsp;';
			else
				m += share.firstpage+'&nbsp;&nbsp;&nbsp;&nbsp;';
			if (page > 1)
			{
				var prevp = current_page - 1;
				m += '<a href=javascript:void(0); onClick=show_list('+prevp+')>'+share.beforepage+'</a>&nbsp;&nbsp;&nbsp;&nbsp;';
			}
			else
		 	 m += share.beforepage+'&nbsp;&nbsp;&nbsp;&nbsp;';
		 	if ((totalpages - page) >= 1)
		 	{
		 		var nextp = current_page + 1;
		 		m += '<a href=javascript:void(0); onClick=show_list('+nextp+')>'+share.nextpage+'</a>&nbsp;&nbsp;&nbsp;&nbsp;';
		 	}
		 	else 
		 	 m +=share.nextpage+'&nbsp;&nbsp;&nbsp;&nbsp;';
		  if (totalpages > 1 && page != totalpages)
		  {
		  	m += '<a href=javascript:void(0); onClick=show_list('+totalpages+')>'+share.finalpage+'</a>';
		  }
		  else
		  	m += share.finalpage;
		  if (totalpages > 1)
		   m += '&nbsp;&nbsp;&nbsp;&nbsp;<a href=javascript:void(0); onClick=show_list(which_page.value)>'+share.goto+'</a>&nbsp;<input type=text name=which_page maxlength=4 size=3>'+share.page;
		  else
	    	m += '&nbsp;&nbsp;&nbsp;&nbsp;'+share.goto+'&nbsp;<input type=text name=which_page maxlength=4 size=3>'+share.page;
	    m += '</font>';
	    m += '</td>';
	    m += '</tr>';
	document.getElementById("listhead").innerHTML = m;
}
	
function show_list(page)
{
	if (totalpages > 0)
	{
		if (page < 1 || page > totalpages)
		{
			alert("Invalid page number.");
			return;
		}
	}
	
	current_page = page;
	var start = (page - 1) * pageline;
	
	var nnn = (page - 1) * pageline;
	if (totalusers > nnn)
		nnn = totalusers - nnn;
	if (nnn < pageline)
	  end = nnn;
	else
		end = pageline;


	var mm = '<table width=750  border="0" cellpadding="0" cellspacing="1">';
		 mm += '<tr bgcolor="ffffff">';
	
			var titles1=new Array(7);
			titles1[0]="ID";
			titles1[1]=share.username;
			titles1[2]=share.ipaddr;
			titles1[3]=share.ratetabdownloadspeed;
			titles1[4]=share.ratetabuploadspeed;
			titles1[5]=share.ratetabdownsum;
			titles1[6]=share.ratetabupsum;
			
			
			
			for (var i=0;i<7;i++) {
				mm += '<td height="20" align="center"><strong><font color="">'+titles1[i]+'</font></strong></td>';
			}
		mm += '</tr>';
	
		
		
		for (var i = start; i < start + end; i++)
		{			
			if (row == 0)
			{
				mm += '	<tr class="style18">';
				row = 1;
			}
			else
			{
				mm += '	<tr class="style19">';
				row = 0;
			}
			mm += '<td height="20" align="center">'+(i+1)+'</td>';
			
			
			mm += '<td height="20" align="center">'+usernames[i]+'</td>';
			mm += '<td height="20" align="center">'+lanips[i]+'</td>';
			mm += '<td height="20" align="center">'+download[i]+'</td>';
			mm += '<td height="20" align="center">'+upload[i]+'</td>';
			mm += '<td height="20" align="center">'+downhistory[i]+'</td>';
			mm += '<td height="20" align="center">'+uphistory[i]+'</td>';
			
		
			mm += '</tr>';
}
	var left_users = 0;
	if (end < pageline)
		left_users = pageline - end;
		
	for (var iii = 0; iii < left_users; iii++)
	{
			if (row == 0)
			{
				mm += '	<tr class="style18">';
				row = 1;
			}
			else
			{
				mm += '	<tr class="style19">';
				row = 0;
			}
			for (var j = 0; j < 7; j++)
				mm += '<td height="20" align="center"></td>';
			mm += '</tr>';
			
	}

	 
		mm += '</table>';
		document.getElementById("List").innerHTML = mm;
	showListHead(page);
}
	
</script>

<table width=750 height="20"	border="0" cellpadding="0" cellspacing="0">
<div id=listhead></div>
<tr>
<td class="style21">
	
<div id=List></div>
</td>
</tr>

</table>
<script>
	show_list(1);
</script>
</BODY></HTML>