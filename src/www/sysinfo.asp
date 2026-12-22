<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>

<SCRIPT>

<% runtime_var(); %>

function ClearSyslog() {
    var f = document.frmSetup;

    f.submit_button.value = "sysinfo";
    f.action.value = "ClearSysLog";
    f.submit();
}

function DownloadSyslog() {
    var f = document.frmSetup;
    document.location.href = "Router.log";

}

function ClearWarninglog() {
    var f = document.frmSetup;

    f.submit_button.value = "sysinfo";
    f.action.value = "ClearWaringLog";
    f.submit();
}

function DownloadWarninglog() {
    var f = document.frmSetup;
    document.location.href = "Warning.log";

}
</SCRIPT></head><body>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
<input type=hidden name=change_action>
<input type=hidden name=action value="InputAtCmd">

<table width="100%" border="0" cellspacing="0" cellpadding="0">
<TR><td colspan=4 align=right>
<SCRIPT>
var __refresh =tailCell( share.sbuttonrefres, "location=cPage" );
document.write(__refresh);
</SCRIPT>
<TR><TD colSpan=4 height=1><hr>
<tr>
<td valign=top>
<TABLE cellSpacing=1 cellPadding=0 border=0 width=100%>
<TR> 
<TD colspan=4 class=titleCell><B><script type="text/javascript">Capture(share.statussyssysversionopstatus)</script></B>
</td>
</tr>
<TR> 

<TD nowrap height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussyscputype)</script>:&nbsp </TD>
<td nowrap valign=bottom><% cpu_type_show(""); %> </TD>
<TD nowrap height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussysmemorysize)</script>:&nbsp </TD>

<td  nowrap valign=bottom>128M</TD>
</TR>	 	


<TR> 
<TD  height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussysserialnumber)</script>:&nbsp 

<td  valign=bottom><% nvram_get("serial_number"); %>


<TD   height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussyssoftwareversion)</script>:&nbsp  

<td  valign=bottom><% nvram_get("software_version"); %>

<TR> 
<TD   height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussysruntime)</script>:&nbsp  

<td  valign=bottom>
<script>
var uptime = <% sys_run_time(""); %>
document.write(timeStr(uptime)); 
</script>

<TD  height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussyscpuloadavg)</script>:&nbsp 

<td valign=bottom><% cpu_loadavg(""); %>%
<TR > 
<TD  height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussysmemoryused)</script>:&nbsp 

<td  valign=bottom><% mem_used(""); %>%    

<TD  height=20 valign=bottom align=right><script type="text/javascript">Capture(share.statussyssessionused)</script>:&nbsp 

<td  valign=bottom><% session_used(""); %>% 
<!--
<TR> 
<TD height=20 valign=bottom align=right>ϵͳʱ��:&nbsp 
<TD ><% sys_current_time(""); %>
-->

<TR><TD colspan=4><hr>
<TR valign=middle> <TD colspan=3 class=titleCell><B><script type="text/javascript">Capture(share.statussyssystemlog)</script></B>
<td align=right><script>
m = "<input type=button class=cmdbutton value=" + share.statussyssystemlogclear + " onclick=ClearSyslog() >&nbsp;&nbsp;";

m += "<input type=button class=cmdbutton value=" + share.statussyssystemlogdownload + " onclick=DownloadSyslog() >&nbsp;";
Capture(m);
</script>
<TR><TD colspan=4>
<TR><TD colspan=4 align=center><textarea rows=18 cols=98 style='font-size:12px;' readonly ><% dumplogs(""); %></textarea>
</TABLE>	

</td>
</tr>
</table>
<script>
DisplayHelp();
DisplayTail();
</script>
</BODY></HTML>
