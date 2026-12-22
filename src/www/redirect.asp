<HTML>
<HEAD>
<META HTTP-EQUIV="CONTENT-TYPE" CONTENT="TEXT/HTML;CHARSET=gbk">

</HEAD>
<BODY>

<script>
 var submit_button = '<% get_web_page_name(); %>';


 if (submit_button == "bind_table.asp")
 	submit_button = "LAN_DHCP_static.asp";
 else if (submit_button == "inport_table.asp")
 	submit_button = "LAN_DHCP_static.asp"; 	
 else if (submit_button == "pop_site.asp")
 	submit_button = "acl_site_mode.asp";
 else if (submit_button == "pop_vs_custom.asp")
 	submit_button = "acl_vServers_mode.asp";
 else if (submit_button == "pop_speapp.asp")
 	submit_button = "acl_special_mode.asp";	
 	
	opener.location = submit_button;
	window.close();
</script>

</BODY>
</HTML>
