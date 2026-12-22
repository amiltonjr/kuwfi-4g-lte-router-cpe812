<HTML>
<HEAD>
<% html_charset(); %>
<META HTTP-EQUIV=Pragma CONTENT=no-cache>

<LINK rel=stylesheet type=text/css href=style.css>

<SCRIPT language=JavaScript src=js/navigatortab.js></SCRIPT>
<SCRIPT language=JavaScript src=js/utils.js></SCRIPT>
<SCRIPT language=JavaScript src=js/spec.js></SCRIPT>
<script language=JavaScript src=js/slider_extras.js></script>
<SCRIPT>
addCfg("video_frame", "video_frame", "<% nvram_get("video_frame"); %>" ); 
var cln_MAC="<% show_http_clientmac(""); %>";
var client_ip="<% nvram_get("http_client_ip");%>";

var v_proto="<% nvram_get("video_port");%>";

var lanip="<% nvram_get("lan_ipaddr"); %>" ;
var wanip="<% nvram_get("wan_ipaddr"); %>";

var lanmask="<% nvram_get("lan_netmask"); %>" ;
var ipAddr;

if ( checkLansubnet(lanip, lanmask, client_ip) == true )
	ipAddr=lanip;
else
{
	if ( wanip !="0.0.0.0" && wanip !="" )
		ipAddr=wanip;
	else
		ipAddr=lanip;
}

var mjpg_run = "<% nvram_get("mjpg_run"); %>";
var video_locat="http://" + ipAddr + ":" + v_proto + "/index.html";
var video_pause="http://" + ipAddr + ":" + v_proto + "/?action=snapshot";
var video_settings="http://" + ipAddr + ":" + v_proto + "/input_0.json";
var video_idx_save = "<% nvram_get("video_idx"); %>";
var only_stream =  "<% nvram_get("only_stream"); %>";
var video_frame_save = "<% nvram_get("video_frame"); %>";
 
var soft_version="<% nvram_get("software_version");%>";
var language1="<% nvram_get("language");%>";
var sele_3g="<% nvram_get("wan_proto");%>";
var signalstrength="<% nvram_get("current_3g_csq");%>";
var wantype ="<% nvram_get("current_3g_type ");%>";
var operatorName="<% nvram_get("current_3g_opt");%>";
var cameraList = "<% nvram_get("cameraList"); %>"; 
var cameraWidth="<% nvram_get("curVideo_width"); %>";
var cameraHeight="<% nvram_get("curVideo_height"); %>";
var ctrlList = <% show_json(); %>;

var camerSetTitle = new Array ( "Brightness","Contrast","Hue","Saturation","Sharpness","Gamma","Backlight Compensation",
"Gain","Power Line Frequency","Hue, Auto","Exposure, Auto","Exposure (Absolute)","White Balance Temperature, Auto",
"White Balance Temperature","White Balance Component, Auto","White Balance Blue Component","White Balance Red Component",
"Focus (absolute)","Focus, Auto","JPEG quality","Exposure, Auto Priority" );

var filterTitle = new Array ( "Brightness","Contrast","Saturation","Hue", "Gain", "Gamma", "Power Line Frequency","Sharpness",
"亮度","对比度","色度","饱和度","增益","伽玛","电源频率","锐度" );

var camerMenuTitle = new Array ( "Auto Mode", "Manual Mode", "Shutter Priority","Aperture Priority" );


	

if ( mjpg_run=="0" )
	video_locat="novideo.asp";

if ( only_stream =="1" )
	video_locat="onlystream.asp";

function matchFilter( namestr )
{
	for (var i=0; i<filterTitle.length; i++ )
	{
		if ( namestr.indexOf(filterTitle[i]) >=0 ) return i+1;
	}
	return 0;
}


function matchTitle ( namestr )
{
		for (var i=0; i<camerSetTitle.length; i++ )
		{
				if ( namestr.indexOf(camerSetTitle[i]) >=0 ) return i+1;
		}
		return 0
}

function matchMenu ( namestr )
{
		for (var i=0; i<camerMenuTitle.length; i++ )
		{
				if ( namestr.indexOf(camerMenuTitle[i])>=0 ) return i+1;
		}
		return 0
}

function translate_language ( )
{
		var ret;
		
		for ( var i=0; i<ctrlList.controls.length; i++ )
		{
				ret = matchTitle ( ctrlList.controls[i].name );
				if ( ret != 0 )
				{
					if ( language1 == 'Chinese' )
					{
						ctrlList.controls[i].name = _camerTitleCn[ret-1];
					}
				}
				if ( ctrlList.controls[i].id == "10094849" )
				{
						for (var j=ctrlList.controls[i].min; j<=ctrlList.controls[i].max; j++ )
						{
							ret = matchMenu ( ctrlList.controls[i].menu[j] );
							if ( ret !=0 )
							{
									if (language1 == 'Chinese')
										ctrlList.controls[i].menu[j] = _camerMenuCn[ret-1];
									else
										ctrlList.controls[i].menu[j] = camerMenuTitle[ret-1];
							}
						}
				}
		}
}
	
function a1()
{
   document.Setup.action.value = "ChangeLanguage";
   document.Setup.submit_button.value = "video";
   document.Setup.language.value="English";
   document.Setup.submit();
}
function a2()
{
  
   document.Setup.submit_button.value = "video";
   document.Setup.action.value = "ChangeLanguage";
   document.Setup.language.value="Chinese";
   document.Setup.submit();
}

function setCamera ( idstr, group, dest, val )
{
	var video_post="http://" + ipAddr + ":" + v_proto + "/?action=command&dest=" + dest + "&plugin=0" +
          						'&id='+ idstr + 
          						'&group=0' + group +
          						'&value=' + val;
  	http_request_setting(1, video_post); 
}

function init( f )
{
	menuFix();
	
	var cmall = new Array();
	var cele = new Array();
	var objSelect = f.video_idx_sel; 
	var obj1Select = f.video_frame_sel;
	
	cfg2Form(f);
	cmall = cameraList.split("#");
	 
	for(var n=0;n<cmall.length-1;n++)
	{ 
	 	cele = cmall[n].split(",");
	 	if ( cele[1]==0 )
	  		tmp = " YUV" + " " + cele[2] + "x" + cele[3];
  		else
  			tmp = "MJPG" + " " + cele[2] + "x" + cele[3];

  		var objOption = new Option(tmp,n); 
		objSelect.options[objSelect.options.length] = objOption; 
	}
	
	f.video_idx_sel.options.selectedIndex =  parseInt(video_idx_save,10);
	
	for(n=1; n<=30; n++)
	{ 
	  	tmp = n + " fps";
  		var obj1Option = new Option(tmp,n); 
		obj1Select.options[obj1Select.options.length] = obj1Option; 
	}	

	f.video_frame_sel.options.selectedIndex =  parseInt(video_frame_save,10) - 1;

	if(sele_3g=="5")
		show_sig_pic("pic",signalstrength);
}

function selectVideo(f)
{
		var d = f.video_idx_sel.options.selectedIndex;      
			
		if ( d != video_idx_save )
		{
			f.video_idx.value = d;
			document.frmSetup.action.value = "video_idx";
			document.frmSetup.submit_button.value = "video";
			document.frmSetup.submit();
		}  
}

function selectVideoFrame(f)
{
		var d = f.video_frame_sel.options.selectedIndex;      
			
		if ( d != video_frame_save )
		{
			f.video_frame.value = d+1;
			document.frmSetup.action.value = "video_frame";
			document.frmSetup.submit_button.value = "video";
			document.frmSetup.submit();
		}  
}  
  
function pop_capwin()
{
	window.open(video_pause,"", 
	'width=1024,height=768,toolbar=no,status=no,scrollbars=yes,resizable=no,menubar=yes');
}
	
function CameraDefault( )
{
		var m;
		for ( var i=0; i<ctrlList.controls.length; i++ )
		{
			// for IPEVO
			if ( matchFilter(ctrlList.controls[i].name)==0 ) continue;
		
			ctrlList.controls[i].value = ctrlList.controls[i].default_v;
			setCamera ( parseInt(ctrlList.controls[i].id), parseInt(ctrlList.controls[i].group), parseInt(ctrlList.controls[i].dest), parseInt(ctrlList.controls[i].value) );
			updateSettins( 2 ); 
		}
}

function updateSettins( v )
{
		var m = '<table border=0 width=140 cellpadding=0 cellspacing=0>';
		
		if ( v == 0 )
		{
			m += '<tr><td class=setDetail>No Camera Server</td>';
		}
		if ( v == 1 )
		{
			m += '<tr><td class=setDetail>Can not control Camera</td>';
		}
		else if ( v == 2 )
		{
			for ( i=0; i< ctrlList.controls.length; i++ )
			{
				// for IPEVO
				if ( matchFilter(ctrlList.controls[i].name)==0 ) continue;
				
				m += '<tr><td colspan=3 width=140 height=20 class=setDetail>' + ctrlList.controls[i].name +':</td>';
				
				min_int = parseInt(ctrlList.controls[i].min);
				max_int = parseInt(ctrlList.controls[i].max);
				
				var nstr = ctrlList.controls[i].id + '~' + ctrlList.controls[i].group + '~' + ctrlList.controls[i].dest;
				
				if ( ctrlList.controls[i].type == '1' )
				{
					m += '<tr><td width=46 class=setMin id="id_' + ctrlList.controls[i].id + '_Min">&nbsp;';
					m += '<td width=50 class=setDetail id="id_' + ctrlList.controls[i].id + '_Detail">&nbsp;';
					m += '<td width=46 class=setMax id="id_' + ctrlList.controls[i].id + '_Max">&nbsp;';
					m += '<tr><td colspan=3 widtd=140  height=20 valign=top><div style="width:138px" id="' + ctrlList.controls[i].id + '"></div>';
				}
				else if ( ctrlList.controls[i].type == '3' )
				{
					m += '<tr><td colspan=3 widtd=140  height=20><select name='+nstr+' onChange=allSetectOnchange(this)>';
	
					for ( var j=min_int; j<=max_int; j++ )
					{
						var tt = parseInt(ctrlList.controls[i].value) == j ? "selected":""; 
						m += '<option value='+j+ ' ' + tt + '>' + ctrlList.controls[i].menu[j]; 
						m += '</option>';
					} 
					m += '</td></tr>';
				} 
				else if ( ctrlList.controls[i].type == '2' )
				{
						var ckstr = ctrlList.controls[i].value=="1" ? "checked":"";
						m += '<tr><td colspan=3 widtd=140  height=20><input type=checkbox name='+nstr+' onClick=allCheckOnclick(this) ' + ckstr + '>';
				}
				//	m += '<tr><td colspan=3 widtd=140  height=20 valign=top><div style="width:138px" id="' + ctrlList.controls[i].id + '"></div>';
				
				m += '<tr><td colspan=3 height=5>&nbsp;';
			}
			m += '<tr><td colspan=3><INPUT class=smallbutton type=button name=default_button value='+share.videodef+' onclick=CameraDefault();>';
		}
		m += '</table>';
		
		getElementById("_Camera_settings").innerHTML = m;
		if ( v == 2 ) showAllCameraSettings ( );
}

function DisplayHead() {
    RenderHeadShell("<form name='frmSetup' method='GET' action='apply.cgi?'>");
}


var http_request = false;

function http_request_setting( pg, url )
{
    http_request = false;
    if (window.XMLHttpRequest) { // Mozilla, Safari,...
        http_request = new XMLHttpRequest();
        if (http_request.overrideMimeType) {
            http_request.overrideMimeType('text/xml');
        }
    } else if (window.ActiveXObject) { // IE
        try {
            http_request = new ActiveXObject("Msxml2.XMLHTTP");
        } catch (e) {
            try {
            http_request = new ActiveXObject("Microsoft.XMLHTTP");
            } catch (e) {}
        }
    }
    if (!http_request) {
        alert('Cannot create an XMLHTTP instance');
        return false;
    } 
   
    if ( pg == 0 )
    	http_request.onreadystatechange =  processRequest;
    else
			http_request.onreadystatechange =  processRequest_set;
			
	  http_request.open('GET', url, true);
    http_request.send(null);
   	         
}


function  processRequest( )
{
    if (http_request.readyState == 4) 
    {
			if (http_request.status == 200 ) 
			{
				var tmp = http_request.responseText;
				//alert(tmp);
			 //if ((typeof tmp)=="object")
					ctrlList = eval( "(" + tmp + ")" );
					
			  if ( ctrlList.controls == 'undefined' )
			  	updateSettins( 1 );
			  else
			  {
			  	//alert(tmp);
			  	updateSettins( 2 );
			  }
			} 
			else 
			{
				ctrlList=0;
				//updateSettins( 0 );
			}
	}
}

function allSetectOnchange( f )
{
	var t = f.name.split('~');
  setCamera ( parseInt(t[0]), parseInt(t[1]), parseInt(t[2]), parseInt(f.value) );
}

function allCheckOnclick( f )
{
	var t = f.name.split('~');
  setCamera ( parseInt(t[0]), parseInt(t[1]), parseInt(t[2]), (f.checked==true?1:0) );
}

function  processRequest_set()
{
    if (http_request.readyState == 4) 
    {
			if (http_request.status == 200) 
			{
				
			} 
			else 
			{
			}
		}
} 

function showAllCameraSettings ( )
{
	
	for ( i=0; i< ctrlList.controls.length; i++ )
	{	

		// for IPEVO
		if ( matchFilter(ctrlList.controls[i].name)==0 ) continue;
		
		min_int = parseInt(ctrlList.controls[i].min);
		max_int = parseInt(ctrlList.controls[i].max);
		
		if ( ctrlList.controls[i].type == '1'  )
		{
				sliderImage = new neverModules.modules.slider(
          {targetId: ctrlList.controls[i].id,
          sliderCss: "winSlider",
          barCss: "winBar",
          min: min_int,
          max: max_int,
          hints: "move the slider",
          showid: "id_"+ctrlList.controls[i].id+"_Detail", 
          showmin: "id_"+ctrlList.controls[i].id+"_Min", 
          showmax: "id_"+ctrlList.controls[i].id+"_Max", 
          group: ctrlList.controls[i].group,
          dest: ctrlList.controls[i].dest
          });
        
        sliderImage.onstart  = function ( ) {with(this){
        getElementById(this.showid).innerHTML = this.getValue();
        getElementById(this.showmin).innerHTML = this.min;
        getElementById(this.showmax).innerHTML = this.max;
         }};
        
        sliderImage.onchange  = function ( ) { with(this){
        getElementById(this.showid).innerHTML = this.getValue() ;
         getElementById(this.showmin).innerHTML = this.min;
        getElementById(this.showmax).innerHTML = this.max;
        setCamera ( parseInt(this.targetId), parseInt(this.group), parseInt(this.dest), parseInt(this.getValue()) );
        } };
        
        sliderImage.onend  = function ( ) { with(this){
        getElementById(this.showid).innerHTML = this.getValue(); 
        getElementById(this.showmin).innerHTML = this.min;
        getElementById(this.showmax).innerHTML = this.max;
        setCamera ( parseInt(this.targetId), parseInt(this.group), parseInt(this.dest), parseInt(this.getValue()) );
        } };
        
        sliderImage.create();
				sliderImage.setValue(parseInt(ctrlList.controls[i].value)); 
		}
	} 
}


</SCRIPT></head><body onLoad=init(document.frmSetup)>
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>


<table width="100%"  border="0" cellspacing="0" cellpadding="0">
<TR><td colspan=4 align=right>

<TR><TD colSpan=4 height=1>
<tr>
<td valign=top>
<input type=hidden name=submit_button >
<input type=hidden name=video_idx>
<input type=hidden name=video_frame>
<input type=hidden name=action>
<TABLE cellSpacing=1 cellPadding=0 border=0 width=100%>
          <TR> 
          <TD class=titleCell><font color=blue><B><script type="text/javascript">Capture(share.navjssysview)</script></B>
        </td>
        <td align=left><script type="text/javascript">Capture(share.resolution)</script>:<select name=video_idx_sel onChange=selectVideo(document.frmSetup);>
				</select>
      </td>
      <TD><script type="text/javascript">Capture(share.videoframe)</script><TD width=150>
	<select name=video_frame_sel onChange=selectVideoFrame(document.frmSetup);></select> <TD width=150>
	<script>
	tmp = '<INPUT class=cmdbutton type=button value=' + share.capture +' onclick=pop_capwin()>';
	document.write(tmp);
	</script>
</tr> 
     <TR> 
       <TD colspan=5>
<script>
	document.write("<DIV align=center>");
	document.write("<IFRAME src=" + video_locat + " id=video_frame frameBorder=0 marginwidth=0 marginheight=0 scrolling=no style=width:516:px;height:440px; width=516  height=440 scrolling=no ALLOWTRANSPARENCY=true>");
	document.write("</IFRAME></DIV>");
</script>
</TD>
</tr>    	
           
</TABLE>	

</td>
</tr>
</table>
<script>
DisplayHelp();
DisplayTail();

if ( ctrlList.controls == 'undefined' )
	updateSettins( 1 );
else
{
	translate_language ( );
	updateSettins( 2 );
}

</script>
</BODY></HTML>



