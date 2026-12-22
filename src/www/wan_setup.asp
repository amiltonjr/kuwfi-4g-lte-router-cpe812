<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>

<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<SCRIPT>
var wan_proto=<% nvram_get("wan_proto");%>;
var conTypeIdx=wan_proto;

function init()
{
location=conURL[conTypeIdx-1];
}
</SCRIPT></head><body onload=init()></BODY></HTML>
