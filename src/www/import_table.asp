<html>
  <head>
    <% html_charset(); %><META HTTP-EQUIV=Pragma CONTENT=no-cache>

<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<script>

addCfg("inport_ipmaclist", "InportIpMac", "");

function tidy(_array)
{
        for(var i=0; i<_array.length-1; i++)
        {
                if(_array[i]=='')
                {
                        for(var j=i+1; j<_array.length; j++)
                        {
                                if(_array[j]!='')
                                {
                                        _array[i]=_array[j];
                                        _array[j]="";
                                        break;
                                }
                        }
                }
        }
        var count=0;
        for(var i=0; i<_array.length; i++)
        {
                if(_array[i]=="") count++;
        }
        _array.length-=count;
}



</script>
</head>

<body>
<form name=frmSetup  method=post action=apply.cgi>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=inport_ipmaclist>
<input type=hidden name=action value="Apply">	
<table align=center width=90%>
<tr> 
	<td><script type="text/javascript">document.write(share.inporttabinputipmacmess)</script>-xx:xx:xx:xx:xx:xx-<% nvram_get("lan_ipaddr"); %><script type="text/javascript">document.write(share.notes)</script></td> 
</tr>
<tr> 
	<td><script type="text/javascript">document.write(share.inporttabattmess)</script></td>
</tr>
</table>
<table align=center width=90%>


<textarea name=ipmac rows=15 cols=60 style="overflow:auto">
</textarea> 
<P>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<input type=button class=actButton id="apply1" onclick=preSubmit()>&nbsp;&nbsp;&nbsp;
<input type=button class=actButton id="cancle1" onclick=refresh(cPage)><script type="text/javascript">document.getElementById("apply1").value=share.sbuttonapply;document.getElementById("cancle1").value=share.sbuttoncancle</script>

</table>
<script>
	
var LANIP = "<% nvram_get("lan_ipaddr"); %>";

lannet = LANIP.split(".");
var LANNETMASK = "<% nvram_get("lan_netmask"); %>";

function checkMAC(mac)
{
	var t = /[0-9a-fA-F]{2}/;
	var m = mac.split(":");
	if (m.length != 6)
	{
		alert(share.inporttabalermacinvalexist);
		return false;
	}
	for (var i = 0; i < 6; i++)
	{
		if (!t.test(m[i]))
		{
			alert(share.inporttabalermacinvalexist);
			return false;
		}		
	}
	return true;
}
function preSubmit()
{
	var f = document.frmSetup;
	
	var strings = f.ipmac.value;

	var ipmac_array = strings.split("\r\n");
	
	if (ipmac_array.length > 50)
	{
		alert(share.inporttabalermax50ipmac);
		return;
	}
	
	tidy(ipmac_array);
	f.inport_ipmaclist.value='';
	
	
	
	for(var i=0; i<ipmac_array.length; i++)
	{
		var ipaddr;
		var sepstr = ipmac_array[i].split(";");
	
	  
		if (sepstr[1])
		{
			alert(share.inporttabalerinvalipmac);
			return;
		}
			
		var splitstring = ipmac_array[i].split("-");
		if (!splitstring[0])
			continue;
		if (!splitstring[1])
			continue;
	
		if (!checkMAC(splitstring[0]))
		{
			return;
		}
		
		if (!checkLansubnet(LANIP, LANNETMASK, splitstring[1]))
		{
			alert(share.inporttabalerinputiplannot);
			return;
		}
		
		if (splitstring[2])	
		{
			f.inport_ipmaclist.value += splitstring[1] + ";" + splitstring[0] + ";" + splitstring[2];
			if (splitstring[3])
				 f.inport_ipmaclist.value += "-" + splitstring[3] + ";" + "1" + "#";
			else
				 f.inport_ipmaclist.value += ";" + "1" + "#";
		}
		else
			f.inport_ipmaclist.value += splitstring[1] + ";" + splitstring[0] + ";" + "" + ";" + "1" + "#";
		
	}
	
	f.submit_button.value = "import_table";
	f.change_action.value = "redirect";
	f.action.value = "Apply";

  f.submit();
		
}
</script>

</form>
</body>
</html>
