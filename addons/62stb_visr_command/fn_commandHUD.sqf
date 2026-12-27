disableSerialization;
private _now = serverTime;
if (STB_Link_roe isNotEqualTo []) then {[] call STB_Link_fnc_roe};
private _active = call STB_Link_active && {STB_Visr_mode != 0};
private _display = findDisplay 46;
private _visible = _active && {!isNull _display} && {!visibleMap} && {!dialog} && {cameraOn == player};
private _controls = uiNamespace getVariable ["STB_Link_commandControls",[]];
private _faults = call STB_Link_fnc_faults;
_faults params ["","","","_critical","","_healthNoise"];
if (STB_Link_notice isNotEqualTo [] && {!_active || {_now >= (STB_Link_notice select 1)} ||
    {(STB_Link_notice select 2) >= 0 && {!(_faults select (STB_Link_notice select 2))}}}) then {
    STB_Link_notice = [];
};
if (STB_Link_timer isNotEqualTo []) then {
    STB_Link_timer params ["_deadline","","_owner","_helmet","_goggles","","","_target"];
    private _issuer = STB_Link_timer select 8;
    if (_issuer != player && {call STB_Link_running} && {(_faults select 2) || {!([player,_issuer] call STB_Link_fnc_direct)}}) then {
        [0] call STB_Link_fnc_countdown;
    };
    // Never replay a missed execution on returning to VISR.
    if (!_active || {_owner != player} || {_helmet != headgear player} || {_goggles != goggles player} || {((_target select 0) select 1) != group player} ||
        {_now >= _deadline + 2} || {(!_visible || {_critical}) && {_now >= _deadline}}) then {
        STB_Link_timer = [];
    };
};
if (STB_Link_roe isEqualTo [] && {STB_Link_timer isEqualTo []} && {STB_Link_notice isEqualTo []}) exitWith {
    [STB_Link_hudHandle] call CBA_fnc_removePerFrameHandler;
    STB_Link_hudHandle = -1;
    uiNamespace setVariable ["STB_Link_commandControls",nil];
    {ctrlDelete _x} forEach _controls;
};
if (!_visible) exitWith {
    {if (!isNull _x) then {_x ctrlShow false}} forEach _controls;
};
if (_controls isEqualTo [] || {isNull (_controls select 0)}) then {
    _controls = [0,1,2,3] apply {_display ctrlCreate ["STB_VisrLabel",-1]};
    {_x ctrlEnable false} forEach _controls;
    uiNamespace setVariable ["STB_Link_commandControls",_controls];
};
_controls params ["_badge","_title","_digits","_notice"];
private _scale = ((safeZoneH / pixelH / 1080) min (safeZoneW / pixelW / 1920)) * STB_Visr_scale;
private _sx = pixelW * _scale;
private _sy = pixelH * _scale;
private _color = call STB_Link_textColor;
private _line = {
    params ["_control","_text","_cx","_cy","_size","_width","_tint",["_fade",0]];
    _control ctrlShow true;
    if (ctrlText _control != _text) then {_control ctrlSetText _text};
    _control ctrlSetPosition [_cx - _width*_sx/2,_cy - _size*_sy*0.7,_width*_sx,_size*_sy*1.4];
    _control ctrlSetFontHeight (_size*_sy);
    _control ctrlSetTextColor _tint;
    _control ctrlSetFade _fade;
    _control ctrlCommit 0;
};
if (STB_Link_notice isEqualTo []) then {
    _notice ctrlShow false;
} else {
    private _info = (STB_Link_notice select 2) < 0;
    if (_critical && {_info}) then {_notice ctrlShow false} else {
        [_notice,STB_Link_notice select 0,0.5,0.5 + safeZoneH*0.095,22,480,[call STB_Link_errorColor,_color] select _info] call _line;
    };
};
if (_critical || {STB_Link_roe isEqualTo []} || {STB_Link_scan isNotEqualTo []}) then {
    _badge ctrlShow false;
} else {
    STB_Link_roe params ["_code","_name","_until"];
    private _expanded = _now < _until;
    private _text = format ["ROE   /   %1",[_code,_name] select _expanded];
    ([_sy] call STB_Link_roeAnchor) params ["_roeX","_roeY"];
    [_badge,_text,_roeX,_roeY,[19,23] select _expanded,340,_color,_healthNoise] call _line;
};
if (_critical || {STB_Link_timer isEqualTo []}) exitWith {
    _title ctrlShow false;
    _digits ctrlShow false;
};
STB_Link_timer params ["_deadline","_label","","","","","_aborted"];
private _left = _deadline - _now;
private _running = _left > 0 && {!_aborted};
private _caption = ["COUNTDOWN",_label] select (_label != "");
_caption = _caption + "   /   " + toUpper ((STB_Link_timer select 7) select 1);
private _value = ["EXECUTE","ABORT"] select _aborted;
private _size = 36;
private _fade = 0;
if (_running) then {
    _caption = _caption + "   /   STAND BY";
    private _number = ceil _left;
    _value = (["","0"] select (_number < 10)) + str _number;
    _size = [42,55] select (_number <= 3);
} else {
    _fade = ((-_left - 1.5) * 2) max 0 min 1;
};
private _cy = 0.5 - safeZoneH * 0.105;
[_title,_caption,0.5,_cy - 46*_sy,18,480,_color,_fade] call _line;
if (_aborted) then {_color = call STB_Link_errorColor};
[_digits,_value,0.5,_cy,_size,340,_color,_fade] call _line;
