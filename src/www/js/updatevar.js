// 调用方法，设置update_timeout -- 多少秒更新一次
// 定义updateclientstatusHTML 函数，处理获取回来的数据
// 定义updateclientstatus()
// 运行 InitializeTimer_status( timeout );

//function updateclientstatus()
//{
//  makeRequest("updateCliStatus.cgi", "ra0");
//}

var http_request = false;
var update_timeout=5;
var update_secs=0;
var timerID = null;
var timerRunning = false;

function makeRequest(url, content) 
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
		alert('Giving up :( Cannot create an XMLHTTP instance');
		return false;
	}
	http_request.onreadystatechange = alertContents;
	http_request.open('POST', url, true);
	http_request.send(content);
}

function makeRequestDefineChangeFunc(url, content, func) 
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
		alert('Giving up :( Cannot create an XMLHTTP instance');
		return false;
	}
	http_request.onreadystatechange = func;
	http_request.open('POST', url, true);
	http_request.send(content);
}

function alertContents() 
{
	if (http_request.readyState == 4) 
	{
		if (http_request.status == 200) 
		{
			updateclientstatusHTML(http_request.responseText); // please define it in the html file
		} 
	}
}

// timeout == 0 update immediately
// timeout == x update after x secs  
function InitializeTimer_status( timeout )
{
    update_secs = timeout;
    StopTheClock_status();
    StartTheTimer_status();
}

function StopTheClock_status()
{
    if(timerRunning)
        clearTimeout(timerID);
    timerRunning = false;
}

function StartTheTimer_status()
{
    if (update_secs==0)
    {
	StopTheClock_status();
	updateclientstatus(); // please define in html file
	update_secs = update_timeout;
	StartTheTimer_status();
    }
    else
    {
        //self.status = update_secs;
        update_secs = update_secs - 1;
        timerRunning = true;
        timerID = self.setTimeout("StartTheTimer_status()", 1000);
    }
}


