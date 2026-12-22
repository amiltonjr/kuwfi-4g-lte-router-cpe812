var cPage=window.location.toString().replace(/.*\//,'');
cPage=cPage.replace(/\?.*/,'');
function dayWriteMap(v1,v2,v3,v4,v5,v6,v7) {
   return (v1|(v2<<1)|(v3<<2)|(v4<<3)|(v5<<4)|(v6<<5)|(v7<<6));
}

// 去掉字符串的头空格（左空格） 
function LTrim(str)
{ 
	var i; 
	for(i=0;i<str.length; i++) 
	{ 
		if(str.charAt(i)!=" ") break; 
	} 
	str = str.substring(i,str.length); 
	return str; 
} 

// 去掉字符串的尾空格（右空格） 
function RTrim(str)
{ 
	var i; 
	for(i=str.length-1;i>=0;i--)
	{ 
		if(str.charAt(i)!=" ") break; 
	} 
	str = str.substring(0,i+1); 
	return str; 
} 
// 去掉字符串的头尾空格（左右空格） 
function Trim(str)
{ 
	return LTrim(RTrim(str)); 
}
 
function cutSpace(I)
{
	var l = I.value.length; 
	
	
	u = "";
	for(var k=0; k<l; k++ )
	{
		ch = I.value.charAt(k);
		if ( ch == " " && u =="" ) continue;
		if ( ch == " " && u !="" ) break;
		u += ch;
	}
	return u;
}

function cutSpace2(I)
{
	var l = I.length; 
	
	
	u = "";
	for(var k=0; k<l; k++ )
	{
		ch = I.charAt(k);
		if ( ch == " " && u =="" ) continue;
		if ( ch == " " && u !="" ) break;
		u += ch;
	}
	return u;
}

function dayReadMap(v, i) {
  return((v>>i)&1);
}
function macsCheck(I,s){
    var m = /[0-9a-fA-F\:]{17}/;
    if(I.length!=17 || !m.test(I)){
       alert(share.utilsinvali+s+","+share.utilsenteragain+".");
       I.value = I.defaultValue;
       return false
    }
    return true
}
function validNumCheck(v,m) {
var t = /[^0-9]{1,}/;
if (t.test(v.value))
{
alert(m) ;
v.value=v.defaultValue;
return 0;
}
return 1 ;
}

function rangeCheck(v,a,b,s) 
{
   if (!validNumCheck(v,s)) return 0;          
   if ((v.value<a)||(v.value>b)) {
      alert(s) ;
      v.value=v.defaultValue ;
      return 0 ;
   } else return 1 ;
}

function rangeCheck_megs(v, a, b, s1, s2) {
    if (!validNumCheck(v, s1)) return 0;

    if ((v.value < a) || (v.value > b)) {
        alert(s2);
        v.value = v.defaultValue;
        return 0;
    } else return 1;
}

function pmapCheck(v,m)
{
	var t = /[^0-9,-]{1,}/;
	var n,s;
	if (t.test(v.value)) 
	{
		alert(m);
		return 0;
	}
	u = v.value.split(",");
	
	if ( u.length == 0 )
	{
		n = Number(u);
		if ( n < 1 || n > 65535 )
		{
			alert(share.utilsinvaliport+"["+ n + "]"+","+share.utilsenteragain+".");
			return 0;
		}
	}
	
	for ( i=0; i<u.length; i++ )
	{
		s = u[i].split("-");
		
		if ( s.length == 0 )
		{
			n = Number(s);
			if ( n < 1 || n > 65535 )
			{
				alert(share.utilsinvaliport+"["+ n + "]"+","+share.utilsenteragain+".");
				return 0;
			}
		}
		if ( s.length == 1 )
		{
			n = Number(s);
			if ( n < 1 || n > 65535 )
			{
				alert(share.utilsinvaliport+"["+ n + "]"+","+share.utilsenteragain+".");
				return 0;
			}
		}
		
		nf = Number(s[0]);
		if ( nf < 1 || nf > 65535 )
		{
			alert(share.utilsinvaliport+" ["+ nf + "]"+","+share.utilsenteragain+".");
			return 0;
		}
		
		nb = Number(s[1]);
		if ( nb < 1 || nb > 65535 )
		{
			alert(share.utilsinvaliport+" ["+ nb + "]"+","+share.utilsenteragain+".");
			return 0;
		}
		
		if ( nb < nf )
		{
			alert(share.utilsinvaliportorder+" ["+ nf + "-" + nb +"]"+","+share.utilsenteragain+".");
			return 0;
		}
	}             
	return 1 ;
}

function scCheck(s,msg) {
var ck=/[\;]/;
if (ck.test(s.value))
{
alert(msg+share.utilsinvalichar+": \;");
return false;
}
return true;
}
function refresh(destination) {
   window.location = destination ;
}
function decomList(str,len,idx,dot) {
//if ( str.length==0) return "";  
//if ( str.indexOf(dot)==-1) return "";
var t = str.split(dot);
//if ( t.length < len ) return "";
return t[idx];
}
function decomListLen(str, dot){
var t = str.split(dot);
return t.length;
}
function typeToIdx(type) {
if (type=="tcp/udp")
return 2 ;
else if(type=="udp")
     return 1 ;
else 
return 0 ;
}
function IdxToType(idx) {
if (idx == 2)
return "tcp/udp" ;
else if(idx == 1)
return "udp" ;
else
return "tcp";
}
function boolToType(bool) {
   if (bool)
      return "tcp" ;
    else return "udp" ;
}
function boolToStr(bool) {
   if (bool)
      return "1" ;
    else return "0" ;
}
function keyCheck(F){
   var ok = 1 ;
var cmplen;
var i;
for (i=1;i<5;i++) if (F.WEPDefKey[i-1].checked) break;
var k=eval('F.key'+i);
  
   if (F.wep_type.selectedIndex==0)
cmplen=10;
else
cmplen=26;
if (k.value.length!=cmplen) {alert(i+share.utilskeylenth+" "+cmplen); ok=0 ;}
   return ok ;
}
function valueToDayIdx(value) {   
   return (value/86400) ;
}
function valueToTimeIdx(value) {   
   return ((value/3600)%24) ;
}
function setCheckValue(t) {   
   if (t.checked) t.value=1 ;
   else t.value=0 ;
}
function showHidden(len) {
   var s = "" ;
   for (i=0;i<len;i++)
      s=s+"*" ;
   return s ;      
}
function combinIP(d1,d2,d3,d4)
{
    var ip=d1.value+"."+d2.value+"."+d3.value+"."+d4.value;
    if (ip=="...")
        ip="";
    return ip;
}
function combinMAC(m1,m2,m3,m4,m5,m6)
{
    var mac=m1.value+":"+m2.value+":"+m3.value+":"+m4.value+":"+m5.value+":"+m6.value;
    if (mac==":::::")
        mac="";
    return mac;
}
function verifyIP0(ipa,msg)
{
var ip=combinIP2(ipa);
if (ip=='' || ip=='0.0.0.0') return true;
return verifyIP2(ipa,msg);
}
function verifyIP2(ipa,msg,subnet)
{
ip = new Array();

if (ipa.value.length==4)
{
	for (var i=0;i<4;i++)
	{
		tmp=cutSpace(ipa[i]);
		if ( tmp =="" )
		{
			alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
			return false;
		}	
		ip[i]=ipa[i].value;
	}
}
else
	ip=ipa.value.split(".");
	
if (ip.length!=4)
{
        alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
	return false;
}
    
    if ( ip[0] == 0 || ip[0] == 255 || ip[3] == 0 || ip[3] == 255 )
    {
    	alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
	return false;
    }
    
    for (var i = 0; i <4; i++)
    {
        d = ip[i];
        if (d <256 && d>= 0)
        {
		if (i!=3 || subnet==1)
			continue;
		else
		{
 			if (d != 255 && d !=0 )
			continue;
		}
        }
        alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
        return false;
    }
    
    	a1 = cutSpace2(ip[0]); a2 = cutSpace2(ip[1]);  
	a3 = cutSpace2(ip[2]);
	if ( a1 == 127 && a2 == 0 && a3 == 0)
	{
		alert ( share.utilsinvali + msg +","+share.utilsenteragain+"." );
		return false;
	}
    return true;
}

function checkLansubnet(lanip, netmask, ipaddr)
{
	var ip1, ip2, ip3, ip4;
	var n1, n2, n3, n4;
	var lan1, lan2, lan3, lan4;
	var str;
	var i1, i2, i3, i4;
	var l1, l2, l3, l4;
	
	str = lanip.split(".");
	if (str.length != 4)
		return false;
	lan1 = str[0];
	lan2 = str[1];
	lan3 = str[2];
	lan4 = str[3];
	
	str = netmask.split(".");
	if (str.length != 4)
		return false;
	n1 = str[0];
	n2 = str[1];
	n3 = str[2];
	n4 = str[3];

	str = ipaddr.split(".");
	if (str.length != 4)
		return false;
	ip1 = str[0];
	ip2 = str[1];
	ip3 = str[2];
	ip4 = str[3];

	i1 = ip1&n1;
	i2 = ip2&n2;
	i3 = ip3&n3;
	i4 = ip4&n4;

	l1 = lan1&n1;
	l2 = lan2&n2;
	l3 = lan3&n3;
	l4 = lan4&n4;


	if (i1 != l1 || i2 != l2 || i3 != l3 || i4 != l4)
		return false;
	return true;
}
function verifyIP3(ipa,msg,subnet)
{
ip = new Array();

if (ipa.value.length==4)
{
	for (var i=0;i<4;i++)
	{
		tmp=cutSpace(ipa[i]);
		if ( tmp =="" )
		{
			alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
			return false;
		}	
		ip[i]=ipa[i].value;
	}
}
else
	ip=ipa.value.split(".");
	
if (ip.length!=4)
{
        alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
	return 0;
}
    
    if ( ip[0] == 0 || ip[0] == 255 || ip[3] == 255 )
    {
    	alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
	return 0;
    }
    
    for (var i = 0; i <4; i++)
    {
        d = ip[i];
        if (d <256 && d>= 0)
        {
		if (i!=3 || subnet==1)
			continue;
		else
		{
 			if (d != 255 )
			continue;
			
		}
        }
        alert(share.utilsinvali + msg +","+share.utilsenteragain+".");
        return 0;
    }
    
    	a1 = cutSpace2(ip[0]); a2 = cutSpace2(ip[1]);  
	a3 = cutSpace2(ip[2]); a4 = cutSpace2(ip[3]); 
	if ( a1 == 127 && a2 == 0 && a3 == 0 )
	{
		alert ( share.utilsinvali + msg +","+share.utilsenteragain+"." );
		return 0;
	}
	if( a4 == 0 )
	{
	 return 2;
	}
	else
	{
		return 1;
	}
}

function decomMAC2(ma,macs,nodef)
{
    var re = /^[0-9a-fA-F]{1,2}:[0-9a-fA-F]{1,2}:[0-9a-fA-F]{1,2}:[0-9a-fA-F]{1,2}:[0-9a-fA-F]{1,2}:[0-9a-fA-F]{1,2}$/;
    if (re.test(macs)||macs=='')
    {
if (ma.length!=6)
{
ma.value=macs;
return true;
}
if (macs!='')
        var d=macs.split(":");
else
var d=['','','','','',''];
        for (i = 0; i <6; i++)
{
            ma[i].value=d[i];
if (!nodef) ma[i].defaultValue=d[i];
}
        return true;
    }
    return false;
}
function decomIP2(ipa,ips,nodef)
{
    var re = /^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$/;
    if (re.test(ips))
    {
        var d =  ips.split(".");
        for (i = 0; i <4; i++)
{
            ipa[i].value=d[i];
if (!nodef) ipa[i].defaultValue=d[i];
}
        return true;
    }
    return false;
}
function combinIP2(dIP)
{
    d = dIP.value.split('.');
    if (d.length!=4) return dIP.value;
    var ip=cutSpace2(d[0])+"."+cutSpace2(d[1])+"."+cutSpace2(d[2])+"."+cutSpace2(d[3]);
    if (ip=="...")
    {
        ip="";
    	return ip;
    }
    ip=parseInt(cutSpace2(d[0]),10)+"."+parseInt(cutSpace2(d[1]),10)+"."+parseInt(cutSpace2(d[2]),10)+"."+parseInt(cutSpace2(d[3]),10);
    if (ip=="...")
        ip="";
    return ip;
}
function combinMAC2(m)
{
    var mac=cutSpace(m[0])+":"+cutSpace(m[1])+":"+cutSpace(m[2])+":"+cutSpace(m[3])+":"+cutSpace(m[4])+":"+cutSpace(m[5]);
mac=mac.toUpperCase();
    if (mac==":::::")
        mac="";
    return mac;
}
function ipMskChk(mn,str)
{
var m=new Array();
if (mn.length==4)
for (i=0;i<4;i++) m[i]=mn[i].value;
else
{
m=mn.value.split('.');
if (m.length!=4) { alert(share.utilsinvali+str+","+share.utilsenteragain+".") ; return 0; }
}
var t = /[^0-9]{1,}/;
for (var i=0;i<4;i++)
{
if (t.test(m[i])||m[i]>255) { alert(share.utilsinvali+str+","+share.utilsenteragain+".") ; return 0; }
}
var v=(m[0]<<24)|(m[1]<<16)|(m[2]<<8)|(m[3]);
   var f=0 ;  
   for (k=0;k<32;k++)
{
if ((v>>k)&1) f = 1;
else if (f==1)
{
alert(share.utilsinvali+str+","+share.utilsenteragain+".") ;
//for(var i=0; i<4; i++) m[i].value=m[i].defaultValue;
return 0 ;
}
}
if (f==0) { alert(share.utilsinvali+str+","+share.utilsenteragain+".") ; return 0; }
return 1;
}
function Cfg(i,n,v)
{
	this.i=i;
	this.n=n;
	this.v=this.o=v;
}

var CA = new Array() ;

function addCfg(n,i,v)
{
	CA.length++;
	CA[CA.length-1]= new Cfg(i,n,v);
}

function idxOfCfg(kk)
{
    if (kk=='undefined') { alert("undefined"); return -1; }
    for (var i=0; i<CA.length ;i++)
    {
        if ( CA[i].n != 'undefined' && CA[i].n==kk )
            return i;
    }
    return -1;
}

function getCfg(n)
{
	var idx=idxOfCfg(n)
	if ( idx>=0)
		return CA[idx].v ;
	else
		return "";
}

function setCfg(n,v)
{
	var idx=idxOfCfg(n)
	if ( idx>=0)
	{
	//debug, if (CA[idx].v != v) alert("setCfg("+n+","+v+")");
		CA[idx].v = v ;
	}
}

function cfg2Form(f)
{
    for (var i=0;i<CA.length;i++)
    {
        var e=eval('f.'+CA[i].n);

        if ( e )
	{
		if (e.name=='undefined') continue;
		if ( e.length && e[0].type=='text' )
		{
			if (e.length==4) decomIP2(e,CA[i].v);
			else if (e.length==6) decomMAC2(e,CA[i].v);
		}
		else if ( e.length && e[0].type=='radio')
		{
			for (var j=0;j<e.length;j++)
			e[j].checked=e[j].defaultChecked=(e[j].value==CA[i].v);
		}
		else if (e.type=='checkbox')
		{
			
			e.checked=e.defaultChecked=Number(CA[i].v);
		}
		else if (e.type=='select-one')
		{
			for (var j=0;j<e.options.length;j++)
			{
				e.options[j].selected=e.options[j].defaultSelected=(e.options[j].value==CA[i].v);
				if (e.options[j].value==CA[i].v) { e.value = CA[i].v; e.options.selectedIndex=j;}		
			}		
		}
		else
			e.value=getCfg(e.name);
		if (e.defaultValue!='undefined')
			e.defaultValue=e.value;
	}
    }
}

var frmExtraElm='';
function form2Cfg(f)
{
    for (var i=0;i<CA.length;i++)
    {
        var e=eval('f.'+CA[i].n);
	if ( e )
	{
		if (e.disabled) continue;
		if ( e.length && e[0].type=='text' )
		{
			if (e.length==4) CA[i].v=combinIP2(e);
			else if (e.length==6) CA[i].v=combinMAC2(e);
		}
		else if ( e.length && e[0].type=='radio')
		{
			for (var j=0;j<e.length;j++)
			if (e[j].checked) { CA[i].v=e[j].value; break; }
		}
		else
		{
			if (e.type=='checkbox')
			{
				
				setCfg(e.name, Number(e.checked) );
			}
			else
				setCfg(e.name, e.value);
		}
	}
    }
}

var OUTF;
var addVarsum=0;
function frmHead(na,to,cmd,go)
{
	OUTF="<FORM name="+na+" action="+to+" method=POST>\n"+
	"<INPUT type=hidden name=CMD value="+cmd+">\n"+
	"<INPUT type=hidden name=GO value="+go+">\n";
}

function frmEnd()
{
	OUTF+="</FORM>\n";
}

function frmAdd(n,v)
{
	set1="<input type=hidden name="+n+" value=\"";
	v=v.replace(/\"/g,"&quot;");
	var r=new RegExp(set1+".*\n","g");
	if (OUTF.search(r)>= 0)
		OUTF=OUTF.replace(r,(set1+v+"\">\n"));
	else
		OUTF += (set1+v+"\">\n");
}

function genForm(n,a,d,g)
{
	frmHead(n,a,d,g);
	var sub=addVarsum;
    	for (var i=0;i<CA.length;i++)
	{
		if (CA[i].v!=CA[i].o)
		{
			//alert ( "i="+i+"\n"+CA[i].v+"\n"+CA[i].o);
			frmAdd("SET"+sub,String(CA[i].i)+"="+CA[i].v);
			sub++;
		}
	}
	if (frmExtraElm.length)
		OUTF+=frmExtraElm;
	frmExtraElm=''; //reset
	frmEnd();
	addVarsum = sub;
	return OUTF;
}
function preLogout(f1) {
   if ((confirm(share.utilslogoutmess))) {
   	addFormElm("nowait",1);
        //subForm(f1,'/goform/aspForm','LOGOUT','4;login.htm');
	return 0;
   }
   return 1;
}
function subForm(f1,a,d,g)
{
	var msg=genForm('aspForm',a,d,g);

/*	if (!confirm(msg))
	{
		addVarsum=0
		return;
	} */


	var newElem = document.createElement("div");
	newElem.innerHTML = msg ;
	f1.parentNode.appendChild(newElem);
	f=document.aspForm;
	f.submit();
	//alert(msg);
	addVarsum=0;
}

function addFormElm(n,v)
{
	var set1='<input type=hidden name='+n+' value="'+v+'">\n';
	frmExtraElm += set1;
}

function addFormVar(n,v)
{
	var set1='<input type=hidden name=SET'+addVarsum+' value="'+n+'='+v+'">\n';
	frmExtraElm += set1;
	addVarsum++;
}

function pwdSame(p,p2)
{
   if (p != p2) { alert(share.utilspasswdiff) ; return 0 ; }
   else return 1 ;
}
function chkPwdUpdate(p,pv,c)
{
if (c.value=='0') return true;
    // modified
    if (!pwdSame(p.value,pv.value)) return false;
    if (!confirm(share.utilschangepasswd))
    {
        c.value=0 ;
        p.value=pv.value=p.defaultValue;
        return false;
    }
    return true;
}
function chkPwd1Chr(p,pv,c)
{
   if (c.value=='0')
   {
  p.value=pv.value=""; // reset to null;
  c.value='1';
}
}
function chkPwd1Chr2(po,p,pv,c)
{
   if (c.value=='0')
   {
  po.value=p.value=pv.value=""; // reset to null;
  c.value='1';
}
}
function chkStrLen(s,m,M,msg)
{
var str=s.value;
if ( str.length <m || str.length> M )
{
alert(msg+" "+share.utilslenthrange+":["+m+" - "+M+"]");
return false;
}
    return true;
}
function isIE()
{
var agt = navigator.userAgent.toLowerCase();
return (agt.indexOf("msie") != -1); // ie
}
function fit2(n)
{
var s=String(n+100).substr(1,2);
return s;
}
function timeStr(t)
{
if(t <0)
{
str='00:00:00';
return str;
}
var s=t%60;
var m=parseInt(t/60)%60;
var h=parseInt(t/3600)%24;
var d=parseInt(t/86400);
var str='';
if (d> 999) { return share.utilsneverdate; }
//if (d) str+=d+share.utilsday;
//str+=fit2(h)+share.utilshour;
//str+=fit2(m)+share.minute;
//str+=fit2(s)+share.seconds;
if (d) str+=d+share.utilsday+':';
str+=fit2(h)+':';
str+=fit2(m)+':';
str+=fit2(s);
return str;
}
// auto,NA,IC,ETS,SP,FR,JP
var dmnRng= new Array(16383,2047,2047,8191,1536,7680,16383);
function chanList(Opt,dn)
{
var j = 0;
for(var i=1;i<=14;i++)
{
if(dmnRng[dn] & (1<<(i-1)))
        {
var fr;
if (i!=14) fr=i*0.005+2.407;
else fr=2.484;
var opn = new Option(i+" - "+fr+"GHz",i);
Opt.options[j++] = opn;
}
}
}
function rmEntry(a,i)
{
if (a.splice)
a.splice(i,1);
else
{
if (i>=a.length) return;
for (var k=i+1;k<=a.length;k++)
a[k-1]=a[k];
a.length--;
}
}
function getStyle(objId) {
var obj=document.getElementById(objId);
if (obj) return obj.style;
else return 0;
}
function setStyle(id, v) {
    var st = getStyle(id);
    if(st) { st.visibility = v; return true; } else return false;
} 

function setZindex(id, v) {
    var st = getStyle(id);
    if(st) { st.zIndex = v; return true; } else return false;
} 
function getparastr(strname) 
{
var hrefstr,pos,parastr,para,tempstr;
hrefstr = window.location.href;
pos = hrefstr.indexOf("?")
parastr = hrefstr.substring(pos+1);
para = parastr.split("&");
tempstr="";
for(i=0;i<para.length;i++)
{  
tempstr = para[i];  
pos = tempstr.indexOf("=");  
if(tempstr.substring(0,pos) == strname) 
{  
return tempstr.substring(pos+1);  
}
}
return null;
}

function NumberCheck(I)
{
m = share.alerinv+'.'; 
if ( !validNumCheck(I,m) ) return 0;
d =parseInt(I.value, 10);
if ( !( d<65536 && d>=0) )
{alert(m);
I.value = I.defaultValue;
return 0;
}
return 1;
}
function PortCheck(I)
{
m =share.utilsinvaportenteragain; 
if ( !validNumCheck(I,m) ) return 0;
d =parseInt(I.value, 10);
if ( !( d<65536 && d>=0) )
{alert(m);
I.value = I.defaultValue;
return 0;
}
return 1;
}

function PortCheckACL(I)
{
m = cutSpace(I);
if ( m=="" ) return 1;
return PortCheck(I)
}

function PortCheck2(I)
{
m = share.utilsinvaportenteragain; 
if ( !validNumCheck(I,m) ) return 0;
d =parseInt(I.value, 10);
if ( !( d<65536 && d>=1025) )
{alert(m);
I.value = I.defaultValue;
return 0;
}
return 1;
}

function IPCheck(I)
{
u=cutSpace(I);
if ( u=="" ) return;
m = share.utilsinvaIPenteragain; 
if ( !validNumCheck(I,m) ) return;
d =parseInt(I.value, 10);
if ( !(d<256 && d>=0) ){
 alert(m);
 I.value = I.defaultValue;
}}
function IP0to254(I)
{
u=cutSpace(I);
if ( u=="" ) return;
m = share.utilsinvaIPenteragain; 
if ( !validNumCheck(I,m) ) return;
d =parseInt(I.value, 10);
if ( !(d<255 && d>=0) )
{ alert(m);
  I.value = I.defaultValue;
}
}
function IP1to254(I)
{
u=cutSpace(I);
if ( u=="" ) return true;
m = share.utilsinvaIPenteragain; 
if ( !validNumCheck(I,m) ) return false;

d =parseInt(I.value, 10);
if ( !(d<255 && d>0) )
{
alert(m);
I.value = I.defaultValue;
return false;
}
return true;
}

function macCheck(I)
{var m1,m2=0,u;
u=cutSpace(I);
if ( u=="" ) { I.value ='00'; return 1; }
m1=parseInt(I.value.charAt(0),16);
m2=I.value.length==2?parseInt(I.value.charAt(1),16):0;
if(isNaN(m1)||isNaN(m2))
{alert(share.utilsinvaMACenteragain);I.value=I.defaultValue; return 0;}
return 1;
}
function macCheck41(I)
{var m1,m2=0,u;
u=cutSpace(I);
if ( u=="" ) { I.value ='00'; return 0; }
m1=parseInt(I.value.charAt(0),16);
m2=I.value.length==2?parseInt(I.value.charAt(1),16):0;
if(isNaN(m1)||isNaN(m2))
{alert(share.utilsinvaMACenteragain);I.value=I.defaultValue; return 0;}
if(m2 == 1 || m2 == 3 || m2 == 5 || m2 == 7 || m2 == 9 || m2 == 11 || m2 == 13 || m2 == 15 )
{alert(share.utilsinvaMACenteragain);I.value=I.defaultValue; return 0;}
return 1;
}
function mtuCheck(I,a,b)
{
m = share.utilsinvalMTU; 
if ( !validNumCheck(I,m) ) return;
d =parseInt(I.value, 10);
if ( d<a || d>b )
{
alert(m);
I.value = I.defaultValue;
}}

function netMaskCheck(I){
m = share.utilsinvaSubnetmenteragain; 
if ( !validNumCheck(I,m) ) return;
d =parseInt(I.value, 10);
if( !(d==0 || d==128 || d==192 || d==224 || d==240 || d==248 || d==252 || d==254 || d==255 ))
{alert(m);I.value = I.defaultValue;}}

function netMaskCheck3(I)
{
m = share.utilsinvaSubnetmenteragain; 
if ( !validNumCheck(I,m) ) return;
d =parseInt(I.value, 10);
if( !(d==0 || d==128 || d==192 || d==224 || d==240 || d==248 || d==252 || d==254 ))	
{alert(m); I.value = I.defaultValue;}}


function GurlWan(q)
{
var s;
if ( q == 1 )
	s = "?quick=1";
else
	s = "";
location="WAN_ethernet_state.asp" + s;
}

var rtwin;

function popRoute()
{

	if(window.rtwin && !window.rtwin.closed)
	{
		 window.rtwin.close();
	}
	rtwin = window.open('route_table.asp',share.utilscurrrouterlist,
            'width=650,height=400,toolbar=no,status=no,scrollbars=no,resizable=no,menubar=no');
}


function verifyMAC(ma,s,sp)
{
    	var t = /[0-9a-fA-F]{2}/;
	m = new Array();
	if (ma.length==6)
	{
		for (var i=0;i<6;i++)
			m[i]=ma[i].value;
	}
	else
		m=ma.value.split(":");
		
	if (sp) { if (m.toString()==',,,,,' ) return true; }
	for (var i=0;i<6;i++)
	{
		if (!t.test(m[i])) { alert(share.utilsinvali+s+","+share.utilsenteragain+".");  return false; }
    	}
    	
    	for(i=0; i<6; i++ )
    		if (m[i] !='00' ) break;
    		
    	if ( i == 6 )
    	{ alert(share.utilsinvali+s+","+share.utilsenteragain+".");  return false; }
    		
    	if ( !macCheck41(ma[0]) ) 
    	{ alert(share.utilsinvali+s+","+share.utilsenteragain+".");  return false; }
    	
    	return true
}

function style_display_on()
{
	if (window.ActiveXObject)
	{ // IE
		return "block";
	}
	else if (window.XMLHttpRequest)
	{ // Mozilla, Safari,...
		return "table-row";
	}
}

function ShowDocumentId( id )
{
	if (window.ActiveXObject) // IE
		document.getElementById(id).style.display = "block";
	else if (window.XMLHttpRequest)  // Mozilla, Safari,...
		document.getElementById(id).style.display = "table-row";

	document.getElementById(id).style.visibility = "visible";
}

function HiddenDocumentId( id )
{
	document.getElementById(id).style.display = "none";
	document.getElementById(id).style.visibility = "hidden";	
}

