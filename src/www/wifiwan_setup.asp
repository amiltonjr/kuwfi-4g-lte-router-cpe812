<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT>
var wan_proto=<% nvram_get("wan_proto");%>;
if ( wan_proto ==6 || wan_proto == 7 || wan_proto ==10)
	 conTypeIdx=wan_proto;
else
	 conTypeIdx=7;
	 	
function init()
{
location=conURL[conTypeIdx-1];
}
</SCRIPT></head><body onload=init()></BODY></HTML>
