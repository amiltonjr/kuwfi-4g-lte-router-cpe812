var isNav = ( navigator.appName.indexOf( "Netscape" ) != -1 );
var isIE = ( navigator.appName.indexOf( "Microsoft" ) != -1 );

var IP_PROTOCOL = "ip_protocol";   
var IP_FMT = "IP";                 

function isStrPort(str) {
   var b,c,d;
   var strPort = str;
   strPort += "";
   if( strPort.length == 0){
   	return true;
   }
   for( b = 0; b <  strPort.length ; b++){
     c = parseInt( strPort.charAt(b),10 );
     if( isNaN(c) ){
    	return false;
     }
   }
   d = parseInt( strPort ,10 );
   if ( isNaN(d) ){
    	return false;
   } 
   if ( ( d >= 65536 ) || ( d <= 0 ) )
        return false;
        
   return true;
}

function cpntCtrl( _ctrl, _frm, _fstElmt, _cnt)
{
    var ctrl = _ctrl, frm = _frm, fstElmt = _fstElmt, cnt = _cnt;
    var check;  
        
    /* if ctrl lose right of control */
    if ( ctrl.disabled == true ) {
        return;
    }   

    if ( ctrl == true ||  ctrl == false ) {
        check = ctrl;
        for ( var i = getIdxOfForm(fstElmt); i < cnt + getIdxOfForm(fstElmt); i++ ) {
            frm[i].disabled = !check;  
        }
        return;
    }   
                        
    switch ( ctrl.type ) {                            
        case "radio":                   
            check = ctrl.checked;                               
            for ( var i = getIdxOfForm(fstElmt); i < cnt + getIdxOfForm(fstElmt); i++ ) {                                               
                frm[i].disabled = !check;                               
            }                                   
            break;          
        case "checkbox":                        
            check = ctrl.checked;                               
            for ( var i = getIdxOfForm(fstElmt); i < cnt + getIdxOfForm(fstElmt); i++ ) {                                               
                frm[i].disabled = !check;                               
            }                                   
            break;              
    } // switch                 
}
function getIdxOfForm( _elmt )
 {
  var elmt = _elmt;
  if ( elmt.type )
   {
    for ( var i=0; i<elmt.form.length; i++ )
     {
      if ( elmt == elmt.form[i] )
      return i;
     }
   }
  return false;
 } // getIdxOfForm()
 // set value to element
function setVle2Elmt( _elmt, _vle, _fmt )
 {
  // for IE 4 that we have to do it
  var elmt = _elmt;
  var vle = _vle;
  var fmt = _fmt;
  switch( elmt.type )
   {
    case "button":
		break;
    case "checkbox":
		if ( vle > 0 || true == vle || "true" == vle || "1" == vle || "on" == vle )
			elmt.checked = true;
		else
			elmt.checked = false;
		break;
    case "radio":
		for ( var i=0; i<elmt.form.length; i++ )
			if ( elmt.name == elmt.form[i].name && ( vle == elmt.form[i].value ) )
			elmt.form[i].checked = true;
		break;
    case "submit":
		break;
    case "text":
	case "hidden":
		if ( fmt == IP_FMT )
		spareIp( elmt, vle );
		else
		elmt.value = vle;
		break;
	case "password":
		elmt.value = vle;
		break;
    case "select-one":
		if ( fmt == IP_PROTOCOL )
		 {
			if ( vle == IPPROTO_TCP )
				vle = "TCP";
			else if ( vle == IPPROTO_UDP )
				vle = "UDP";
			else
				vle = "";      
		 }  
		for ( var i=0; i<elmt.options.length; i++ )
		 {
			if ( elmt.options[i].value == vle )
			{
				elmt.selectedIndex = i;
				return;
			}
		 }
		//elmt.selectedIndex  = vle;
		break;
    case "textarea":
		elmt.value=vle;
		break;
    case "hidden":
		break;
   }       
  return;
 } // setVle2Elmt()
// get value from element
function getVleFromElmt( _elmt, _fmt )
 {
  // for IE 4 that we have to do it
  var elmt = _elmt;
  var fmt = _fmt;
  var idx = getIdxOfForm( elmt );
  switch( elmt.type )
   {
    case "button":
    break;
    case "checkbox":
    if ( elmt.checked == true )
    return "1";
    else
    return "0";
    break;
    case "radio":
    for ( var i=0; i<elmt.form.length; i++ )
    if ( elmt.name == elmt.form[i].name && (true == elmt.form[i].checked ) )
    return elmt.form[i].value;
    break;
    case "submit":
    break;
    case "text":
    case "hidden"://janetsong, add, 2005-01-04
    if ( fmt == IP_FMT )
    if ( mixIp( elmt ) != false )
    return mixIp( elmt );
    else
    return "";
    else
    return elmt.value;
    break;
    case "password":
	return elmt.value;
    break;
    case "select-one":
    for ( var i=0; i<elmt.options.length; i++ )
    if ( elmt.options[i].selected == true )
     {
      return elmt.options[i].value;
     }
    break;
   }
 } // setVle2Elmt()
//Janet, 2004-12-23
function TR(val)
{
	return val;
}
function enableAllElement(obj) {
	var els = obj.elements; 
	for(i=0; i<els.length; i++){
		els[i].disabled = false;
	}
}
function disableAllElement(obj) {
	var els = obj.elements; 
	for(i=0; i<els.length; i++){
		els[i].disabled = true;
	}
}