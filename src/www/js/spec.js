var month=["JAN","FEB","MAR","APR","MAY","JUN","JUL","AUG","SEP","OCT","NOV","DEC"];
function show_month_option()
{
var str=new String("");
var i;
for(i=1;i<=12;i++)
{
str="";
str+="<option value="+i+">"+month[i-1]+"</option>";
document.write(str);
}
}
function show_day_option()
{
var str=new String("");
var i;
for(i=1;i<=31;i++)
{
str="";
str+="<option value="+i+">"+i+"</option>";
document.write(str);
}
}
function WriteWanOptions(i)
{
var sel=new Array('','','','','','');
sel[i]=' selected';

document.write('<option value=1'+sel[1]+'>'+share.specstaticaddrmess
+'<option value=2'+sel[2]+'>'+share.specdynaaddrmess
+'<option value=4'+sel[4]+'>'+share.specpppoemess
);
}
var conURL=new Array("WAN_ethernet_static.asp",
"WAN_ethernet_dynamic.asp",
"WAN_ethernet_transbridge.asp",
"WAN_ethernet_pppoe.asp",
"wan_3g.asp",
"Wifi_client_static.asp",
"Wifi_client_dynamic.asp",
"ap_client_static.asp",
"ap_client_dynamic.asp",
"Wifi_client_pppoe.asp",
"ap_client_pppoe.asp"
);


function WriteWiFiWanOptions(i)
{
var sel=new Array('','','','','','','','');

sel[i-6]=' selected';

document.write('<option value=6'+sel[0]+'>'+share.specwifistatic
+'<option value=7'+sel[1]+'>'+share.specwifidyna
+'<option value=10'+sel[4]+'>'+share.specwifipppoe
);
}

function WriteApWanOptions(i)
{
var sel=new Array('','','','','','','','');

sel[i-8]=' selected';

document.write('<option value=8'+sel[0]+'>'+share.specapclientstatic
+'<option value=9'+sel[1]+'>'+share.specapclientdyna
+'<option value=11'+sel[3]+'>'+share.specapclientpppoe
);
}

function selectIPModeWAN(index)
{
	index = index - 1;

	eval("location=conURL[index]");
}


