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

var cfg_reboot_enable = "<% nvram_get("reboot_enable"); %>";
var cfg_reboot_hour = "<% nvram_get("reboot_start_hour"); %>";
var cfg_reboot_min = "<% nvram_get("reboot_start_min"); %>";
var cfg_cool_reboot = "<% nvram_get("cool_reboot_enable"); %>";
var cfg_swapsim = "<% nvram_get("reboot_swapsim_enable"); %>";

function syncRebootFields(f) {
  var enabled = !!f.chk_reboot_enable.checked;
  f.reboot_start_hour.disabled = !enabled;
  f.reboot_start_min.disabled = !enabled;
  f.chk_cool_reboot.disabled = !enabled;
  f.chk_swapsim.disabled = !enabled;
}

function init(f) {
  f.chk_reboot_enable.checked = cfg_reboot_enable == "1";
  f.reboot_start_hour.value = cfg_reboot_hour !== "" ? cfg_reboot_hour : "4";
  f.reboot_start_min.value = cfg_reboot_min !== "" ? cfg_reboot_min : "5";
  f.chk_cool_reboot.checked = cfg_cool_reboot == "1";
  f.chk_swapsim.checked = cfg_swapsim == "1";
  syncRebootFields(f);
}

function saveSchedule(f) {
  var hStr = Trim(f.reboot_start_hour.value);
  var mStr = Trim(f.reboot_start_min.value);
  if (!/^\d{1,2}$/.test(hStr)) {
    alert(share.strestartinvalidhour);
    f.reboot_start_hour.focus();
    return false;
  }
  if (!/^\d{1,2}$/.test(mStr)) {
    alert(share.strestartinvalidmin);
    f.reboot_start_min.focus();
    return false;
  }
  var h = parseInt(hStr, 10);
  var m = parseInt(mStr, 10);
  if (isNaN(h) || h < 0 || h > 23) {
    alert(share.strestartinvalidhour);
    f.reboot_start_hour.focus();
    return false;
  }
  if (isNaN(m) || m < 0 || m > 59) {
    alert(share.strestartinvalidmin);
    f.reboot_start_min.focus();
    return false;
  }

  f.reboot_start_hour.value = String(h);
  f.reboot_start_min.value = String(m);
  f.reboot_enable.value = f.chk_reboot_enable.checked ? "1" : "0";
  f.cool_reboot_enable.value = f.chk_cool_reboot.checked ? "1" : "0";
  f.reboot_swapsim_enable.value = f.chk_swapsim.checked ? "1" : "0";
  f.submit_button.value = "st_restart";
  f.action.value = "Apply";
  f.submit();
  return true;
}

function makeSure(f) {
  if (confirm(share.strestartrestartmess)) {
    f.submit_button.value = "index";
    f.action.value = "Reboot";
    f.submit();
    return true;
  }
  return false;
}
</SCRIPT>
</HEAD>
<body onload="init(document.frmSetup);">
<script>
DisplayMenu(<% nvram_get("BaseMode"); %>);
</script>
<input type="hidden" name="submit_button" value="">
<input type="hidden" name="change_action">
<input type="hidden" name="action" value="Apply">
<input type="hidden" name="reboot_enable" value="0">
<input type="hidden" name="cool_reboot_enable" value="0">
<input type="hidden" name="reboot_swapsim_enable" value="0">

<table width="100%" border="0" cellspacing="0" cellpadding="0">
<tr>
<td valign="top">

  <div class="ui-section">
    <div class="ui-section-header">
      <h2 class="ui-section-title"><script type="text/javascript">Capture(share.strestartschedtitle)</script></h2>
    </div>

    <label class="ui-check-row">
      <input type="checkbox" name="chk_reboot_enable" value="1" onclick="syncRebootFields(this.form)">
      <span><script type="text/javascript">Capture(share.strestartschedenable)</script></span>
    </label>

    <div class="ui-field-grid">
      <div class="ui-field">
        <label for="reboot_start_hour"><script type="text/javascript">Capture(share.strestartschedtime)</script></label>
        <div class="ui-time-group">
          <input id="reboot_start_hour" name="reboot_start_hour" type="text" inputmode="numeric" maxlength="2" size="3" aria-label="Hour">
          <span>:</span>
          <input id="reboot_start_min" name="reboot_start_min" type="text" inputmode="numeric" maxlength="2" size="3" aria-label="Minute">
        </div>
      </div>
    </div>

    <label class="ui-check-row">
      <input type="checkbox" name="chk_cool_reboot" value="1">
      <span><script type="text/javascript">Capture(share.strestartcool)</script></span>
    </label>

    <label class="ui-check-row">
      <input type="checkbox" name="chk_swapsim" value="1">
      <span><script type="text/javascript">Capture(share.strestartswapsim)</script></span>
    </label>

    <div class="ui-note">
      <script type="text/javascript">Capture(share.strestartschednote)</script>
    </div>

    <div class="ui-actions">
      <input class="mainbutton btn-primary" type="button" id="saveSchedBtn" onclick="saveSchedule(this.form);">
      <script type="text/javascript">document.getElementById("saveSchedBtn").value = share.sbuttonsave;</script>
    </div>
  </div>

  <div class="ui-section">
    <div class="ui-section-header">
      <h2 class="ui-section-title"><script type="text/javascript">Capture(share.strestartrestart)</script></h2>
    </div>
    <p class="textCell" style="margin:0 0 12px; padding:0;">
      <script type="text/javascript">Capture(share.strestartpushbuttonrestart)</script>
    </p>
    <div class="ui-actions" style="margin-top:0;">
      <input class="bigbutton btn-danger" type="button" onclick="makeSure(this.form);" id="restart1">
      <script type="text/javascript">document.getElementById("restart1").value = share.strestartnow + "...";</script>
    </div>
    <div class="ui-note">
      <strong><script type="text/javascript">Capture(share.attention)</script>:</strong>
      <script type="text/javascript">Capture(share.strestartmess1)</script>.
    </div>
  </div>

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
