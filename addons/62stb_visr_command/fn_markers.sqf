disableSerialization;
private _active = call STB_Link_active && {STB_Visr_mode != 0};
if (STB_Link_plan isNotEqualTo [] && {!_active || {STB_Link_planOwner isNotEqualTo [player,headgear player,goggles player,group player]}}) then {
    call STB_Link_resetPlan;
    [[]] call STB_Link_fnc_clear;
};
private _expired = STB_Link_marks select {
    _x params ["","","_expires","_wearer","_helmet","_goggles"];
    !_active || {serverTime >= _expires} || {_wearer != player} ||
        {_helmet != headgear player} || {_goggles != goggles player} ||
        {(_x select 13) != group player}
};
if (_expired isNotEqualTo []) then {
    [_expired apply {(_x select 0) select 3},"INTERRUPTED"] call STB_Link_fnc_clear;
};
private _display = findDisplay 46;
if (isNull _display || {STB_Link_marks isEqualTo []}) exitWith {};
(call STB_Link_fnc_faults) params ["","_navigation","_comms","_critical","_noise","","","_linkNoise"];
private _show = !_critical && {!visibleMap} && {!dialog} && {cameraOn == player};
private _scale = ((safeZoneH / pixelH / 1080) min (safeZoneW / pixelW / 1920)) * STB_Visr_scale;
private _color = call STB_Link_textColor;
private _occupied = [];
private _index = call STB_Link_orderIndex;
if (_index >= 0) then {
    private _mark = STB_Link_marks select _index;
    // Renew only an already delivered stage. A missed cancel cannot leave it up forever.
    if ((_mark select 10) == player && {(_mark select 12) != ""} && {serverTime - (_mark select 14) >= 8}) then {
        _mark set [14,serverTime];
        ["renew",[_mark select 11],_mark select 9] call STB_Link_fnc_send;
    };
    if (_show && {!_navigation} && {(_mark select 8) < 0} && {((_mark select 0) select 0) == "Move"} &&
        {[_mark select 1] call STB_Link_atPoint}) then {
        _mark set [8,serverTime];
    };
    [STB_Link_marks select _index,_display,_show && {!_comms},pixelW*_scale,pixelH*_scale,_color,_occupied,_navigation,_linkNoise] call STB_Link_fnc_incoming;
};
if (STB_Link_timer isNotEqualTo []) then {
    private _cy = 0.5 - safeZoneH * 0.105;
    _occupied pushBack [0.5,_cy - 40 * pixelH * _scale];
    _occupied pushBack [0.5,_cy + 5 * pixelH * _scale];
};
if (STB_Link_roe isNotEqualTo []) then {
    private _sy = pixelH * _scale;
    ([_sy] call STB_Link_roeAnchor) params ["_roeX","_roeY"];
    _occupied pushBack [_roeX,_roeY - 50 * _sy,282];
    _occupied pushBack [_roeX,_roeY,282];
};
// Reserve the order's wider label before positioning nearby reports.
private _draw = {
    private _fade = [_noise,_noise max _linkNoise] select ((_this select 0) select 4);
    [_this,_display,_show,pixelW * _scale,pixelH * _scale,_color,_occupied,_navigation,_fade] call STB_Link_fnc_marker;
};
if (_index >= 0) then {(STB_Link_marks select _index) call _draw};
{
    if (_forEachIndex != _index) then {_x call _draw};
} forEach STB_Link_marks;
