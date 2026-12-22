
function isIE()
{
	return (document.all && window.ActiveXObject && !window.opera) ? true : false;
}
 

function getBodySize()
{
	var bodySize = [];
	
	if (self.innerHeight) { // all except Explorer 
		bodySize[0] = self.innerWidth; 
		bodySize[1] = self.innerHeight; 
	} else if (document.documentElement && document.documentElement.clientHeight) { // Explorer 6 Strict Mode 
		bodySize[0] = document.documentElement.clientWidth; 
		bodySize[1] = document.documentElement.clientHeight; 
	
	} else if (document.body) { // other Explorers 
		bodySize[0] = document.body.scrollWidth; //document.body.clientWidth; 
		bodySize[1] = document.body.scrollHeight;//document.body.clientHeight;
	} 

/*	with(document.documentElement) 
	{
		bodySize[0] = (scrollWidth>clientWidth)?scrollWidth:clientWidth;
		bodySize[1] = (scrollHeight>clientHeight)?scrollHeight:clientHeight;
  } */
  return bodySize;
}
 
function createCoverDiv()
{
	var coverDiv = document.createElement('div');
  	document.body.appendChild(coverDiv);
	var bodySize = getBodySize();
	with(coverDiv.style) 
	{
		display = 'none';
		position = 'absolute';
		background = '#CCCCCC';
		left = '0px';
		top = '0px';
		
		width = bodySize[0] + 'px'
		height = bodySize[1] + 'px';
		zIndex = 10000;
		if (isIE()) 
			filter = "Alpha(Opacity=60)";
		else
			opacity = 0.6;
	}
	coverDiv.id = '_cover_div';
	// for IE6  stupid!
	document.getElementById("_cover_div").innerHTML ='<iframe style="position:absolute; visibility:inherit; top:0px; left:0px; width:' + bodySize[0] + 'px; height:' + bodySize[1] + 'px; z-index:-1; filter="progid:DXImageTransform.Microsoft.Alpha(style=0,opacity=60)";opacity:0.6;"></iframe>';
}

function createDiagDiv(diagDivWidth, diagDivHeight, winInnerHtml)
{
	var signDiv = document.createElement('div');
	document.body.appendChild(signDiv);
	with (signDiv.style) 
	{
		display = 'none';
		cursor='move';
		position = 'absolute';
		var bodySize = getBodySize();
		left = (bodySize[0] - diagDivWidth)/2 + 'px';
		top = (bodySize[1] - diagDivHeight)/2 + 'px';
		width = diagDivWidth + 'px';
		height = diagDivHeight + 'px'; 
		zIndex = 10001;
		background = '#FFFFFF';
		border = '#777777 solid 1px';
	}
	signDiv.id = '_diag_div';
	signDiv.align = "center";
	document.getElementById("_diag_div").innerHTML = winInnerHtml;
}

 
  //以下是拖拽。。。
var offsetX = 0;
var offsetY = 0;
var currentLeft = 0;
var currentTop = 0;
var isDrag = false;

function stopEvent(evt)
{
	var event = window.event?window.event:evt;
	if (event.preventDefault) 
	{
		event.preventDefault();
		event.stopPropagation();
	} 
	else 
	{
		event.returnValue = false;
	}
}
 
function drag()
{
  
  document.getElementById('_diag_div').onmousedown = function(evt)
  {
   var evt = window.event?window.event:evt;
   if ((evt.which && evt.which == 1 ) || (evt.button && evt.button == 1))
   {
     isDrag = true;
     offsetX = evt.clientX;
     offsetY = evt.clientY;
     currentLeft = parseInt(document.getElementById('_diag_div').style.left);
     currentTop = parseInt(document.getElementById('_diag_div').style.top);
   }
   stopEvent(evt);
  }
  
  document.onmousemove = function(evt)
  {
	if(isDrag)
	{
		var evt = window.event?window.event:evt;
		document.getElementById('_diag_div').style.left = evt.clientX - offsetX + currentLeft +'px';
		document.getElementById('_diag_div').style.top = evt.clientY - offsetY + currentTop +'px';
	}
	stopEvent(evt);
  }
   
  document.onmouseup = function(evt)
  {
  	if(isDrag)
  	{
		isDrag = false;
		var evt = window.event?window.event:evt;
		currentLeft = parseInt(document.getElementById('_diag_div').style.left);
		currentTop = parseInt(document.getElementById('_diag_div').style.top);
	}
	stopEvent(evt);
  }
  
 }
 
 function closeDiag()
 {
	coverObj = document.getElementById("_cover_div");
	diagObj = document.getElementById("_diag_div");
		
	coverObj.style.display = 'none';
	diagObj.style.display = 'none';
	document.body.style.overflow = '';
		
	document.body.removeChild(coverObj);
	document.body.removeChild(diagObj);
 };
 
 
 
function showDiag( diagDivWidth, diagDivHeight, winInnerHtml, dragflag ) 
{
	
	createCoverDiv();
	createDiagDiv(diagDivWidth, diagDivHeight, winInnerHtml);
	
	document.getElementById("_cover_div").style.display = ''; 
	document.getElementById("_diag_div").style.display = ''; 
	document.body.style.overflow = "hidden";
  
	if ( dragflag ) drag();
}
 
function openalert( head, msg )
{
	var flow = '<div style="background:#2481D1;width:410;height:24px;text-align:center;font-weight:bold;font-size:14px;FONT-FAMILY:verdana;color:white">' + head + '</div>'
       + '<div style="margin:15px 5px 2px 5px;width:406; word-wrap:break-word; word-break:normal;height:104px;text-align:left;font-weight:bold;font-size:12px;">' + msg + '</div>'
       + '<div style="margin:3px 3px 0px 3px;"><hr></div>'
       + '<div><input type="button" style="width:80px" value="OK" onclick="closeDiag();"/></div>';

	showDiag( 410, 192, flow, 1 ); 
}

function openalert2( head, msg )
{
	var flow = '<div style="background:#2481D1;width:410;height:24px;text-align:center;font-weight:bold;font-size:14px;FONT-FAMILY:verdana;color:white">' + head + '</div>'
       + '<div style="margin:15px 5px 2px 5px;width:406; word-wrap:break-word; word-break:normal;height:104px;text-align:left;font-weight:bold;font-size:12px;">' + msg + '</div>'
       + '<div style="margin:3px 3px 0px 3px;"><hr></div>'
       + '<div><input type="button" style="width:80px" value="OK" onclick="gotowanpin();"/>&nbsp;<input type="button" style="width:80px" value="Close" onclick="closeDiag();"/></div>';

	showDiag( 410, 192, flow, 1 ); 
}


