<HTML>
<HEAD>
<META http-equiv="Pragma" content="no-cache">
<% html_charset(); %>
<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>


<SCRIPT>
var lanip="<% nvram_get("lan_ipaddr"); %>";
var wanip="<% nvram_get("wan_ipaddr"); %>";

var max = 20;
<% static_route_setting(""); %>
var titleList=new Array();

<% runtime_var(); %>

function init(f)
{
	cfg2Form(f);
	selRt(f);
}

function selRt(f)
{	
	var m, indx;
	
	indx = f.SelectRT.selectedIndex + 1;

	m = getCfg ("srList"+indx);
	
	if ( m =="" )
	{
		f.textRemark.value = "";
		f.DesIP.value = "0.0.0.0";
		f.DesMask.value = "0.0.0.0";
		f.NextHopIP.value = "0.0.0.0";
	}
	else
	{
		v = m.split(";");
		if ( v.length>=6 )
		{
			f.textRemark.value = v[0];
			f.DesIP.value = v[1];
			f.DesMask.value = v[2];
			f.NextHopIP.value = v[3];
		}
	}	
}
function checkexistroute(destip)
{	
	var m;
	
	for (var indx = 1; indx < max ; indx++ )
	{
		m = getCfg ("srList"+indx);

		if ( m !="" )
		{
			v = m.split(";");
			if ( v.length>=6 )
			{
				if( destip == v[1] ) return false;
			}
		}
	}
	return true;
}
function DelRoute(f)
{ 
	var indx;
	
	if ( !confirm ( share.routestaconfirmdeloneroulist ) ) return;
	indx = f.SelectRT.selectedIndex + 1;
	
	f.static_route_index.value=indx;
  	f.static_route_action.value=2;
   	
	f.submit_button.value = "route_static";
	f.action.value = "Apply";
  	f.submit();	
}


function submitF(f)
{
	var m, indx;
	
	indx = f.SelectRT.selectedIndex + 1;
	

	if ( !scCheck(f.textRemark,share.notes)) return ;
	
	if ( cutSpace(f.DesIP) =='0.0.0.0' && cutSpace(f.DesMask)=='0.0.0.0' ) nettype=2;
	else 
	{
		nettype=verifyIP3(f.DesIP,' '+share.disaddr);
	
		if (nettype==0) return ;

		nettype=nettype-1;

    		if (!ipMskChk(f.DesMask,' '+share.subnetmask)) return ;
    	}

    	if (!verifyIP2(f.NextHopIP,' '+share.nethopaddr)) return ;
    	
    	s1 = combinIP2(f.DesIP);
    	s2 = combinIP2(f.DesMask);
    	s3 = combinIP2(f.NextHopIP);
    	
		if (s3 == lanip || s3 == wanip){
			alert(share.routestaalernethopnotlanwanip);
			return;
		}
		if ( checkexistroute(f.DesIP.value) == false ){
			alert(share.routestaalerstaticdisaddrsame);
			return;
		}
    	setCfg("srList"+indx,f.textRemark.value+";"+s1+";"+s2+";"+s3+";"+"0"+";"+nettype);
   
    f.static_route.value = f.textRemark.value+";"+s1+";"+s2+";"+s3+";"+"0"+";"+nettype;
   	f.static_route_index.value=indx;
   	f.static_route_action.value=1; //1 for add; 2 for del
   		
  	f.submit_button.value = "route_static";
		f.action.value = "Apply";
  	f.submit();
    	
}
</SCRIPT>
</HEAD>
<BODY onLoad="init(document.frmSetup);">
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type=hidden name=submit_button value="">
		<input type=hidden name=change_action>
		<input type=hidden name=action value="Apply">
    <input type=hidden name=static_route value="">
    <input type=hidden name=static_route_index value=>
    <input type=hidden name=static_route_action value="">
<table width="100%" height=250 border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign=top>
	
<TABLE cellSpacing=0 cellPadding=2 border=0 width=100%>
          <TBODY>
            <TR>
              <TD colspan=2 class=titleCell><B><script type="text/javascript">Capture(share.routestastaticrou)</script></B></TD>
            </TR>
            <TR>
              <TD width=150 class=textCell><script type="text/javascript">Capture(share.routestachoose)</script></TD>
              <TD class=textCell><select name=SelectRT size=1 onChange=selRt(this.form)>
             <script>
             	var m, s, t;
             	for(i=0; i<max; i++ )
                {
                	m = getCfg ("srList"+(i+1));
                	v = m.split(";");
                	
                	s="<option value="+i+">"+ (i+1) + " ---&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"+"</option>";
                	
                	if ( v.length >= 6 )
                	{
                		if ( v[0] != "" )
                		{
                			t = "";
                			if ( v[0].length > 9 )
                			{
                				for(j=0; j<6; j++ )  t += v[0].charAt(j);
                				t += "...";
                			}
                			else
                			{
                				t = v[0];
                				for(j = v[0].length; j<9; j++ ) t += ' ';
                			}	 
                			s="<option value="+i+">"+ (i+1) + " " + t + "</option>";
                		}
                	}
                	document.write(s);
                }
             </script>
             </select>
	      &nbsp;	
              <input type=button class=mainbutton id="delthis1" onClick=DelRoute(this.form)>
               <script type="text/javascript">document.getElementById("delthis1").value=share.routestadelthis</script></TD>
            </TR>
            <TR>
              <TD class=textCell><script type="text/javascript">Capture(share.notes)</script></TD>
              <TD class=textCell><input name="textRemark" type="text" size="25" maxlength="31"></TD>
            </TR>
            <TR>
              <TD class=textCell>&nbsp;</TD>
              <TD class=textCell>&nbsp;</TD>
            </TR>
            <TR>
              <TD class=textCell><script type="text/javascript">Capture(share.disaddr)</script> </TD>
              <TD class=textCell><input name="DesIP" type="text" size="25" maxlength="15"></TD>
            </TR>
            <TR>
              <TD class=textCell><script type="text/javascript">Capture(share.subnetmask)</script></TD>
              <TD class=textCell>
                <input name="DesMask" type="text" size="25" maxlength="15"></TD>
            </TR>
            <TR>
              <TD class=textCell><script type="text/javascript">Capture(share.nethopaddr)</script></TD>
              <TD class=textCell><input name="NextHopIP" type="text"  size="25" maxlength="15"></TD>
            </TR>
            <TR>
              <TD class=textCell>&nbsp;</TD>
              <TD class=textCell>&nbsp;</TD>
            </TR>
            
      </TABLE>

</td>
</tr>
<SCRIPT>
DisplaySubmit(); 
</SCRIPT>
</table>
<script>
DisplayHelp();
DisplayTail();
</script> 
</BODY></HTML>
