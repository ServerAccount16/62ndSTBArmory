disableSerialization;
params ["_mark","_display","_show","_sx","_sy","_color","_occupied","_navigation","_noise"];
_mark params ["_spec","_point","_expiry","","","","_receipt","_facing","_arrival"];
_receipt params ["","_tag","_answer","_until","","","","_recall"];
private _prompt = !_navigation && {_arrival >= 0} && {serverTime < _arrival + 4} &&
    {_until <= serverTime} && {(_answer param [0,""]) in ["","ACK","WAIT"]} && {[_point] call STB_Link_atPoint};
if (_prompt) then {_until = _arrival + 4};
private _left = (_expiry min _until) - serverTime;
private _controls = uiNamespace getVariable ["STB_Link_incoming",[]];
if (!_show || {_left <= 0}) exitWith {
    {if (ctrlShown _x) then {_x ctrlShow false}} forEach _controls;
};
if (_controls isEqualTo [] || {isNull (_controls select 0)}) then {
    _controls = [0,1] apply {_display ctrlCreate ["STB_VisrLabel",-1]};
    {_x ctrlEnable false} forEach _controls;
    uiNamespace setVariable ["STB_Link_incoming",_controls];
};
private _heading = "INCOMING ORDER   /   " + _tag;
if ((_mark select 12) != "") then {
    _heading = format ["STAGE %1   /   %2",_mark select 12,_tag];
};
private _detail = toUpper (_spec select 0);
_heading = _heading + "   /   " + toUpper ((_mark select 9) select 1);
if (_answer isEqualTo [] || {_recall}) then {
    if (_recall && {(_mark select 12) == ""}) then {
        _heading = format ["RECALL   /   %1   /   %2",_tag,toUpper ((_mark select 9) select 1)];
    };
    if (!_navigation && {!(_spec select 4)}) then {
        private _origin = eyePos player;
        private _bearing = round (_origin getDir _point) mod 360;
        private _digits = "00" + str _bearing;
        _detail = format ["%1    /    BRG %2    /    %3 m",_detail,_digits select [count _digits - 3],round (_origin vectorDistance _point)];
        if (_facing >= 0) then {
            _detail = format ["%1   /   DIR %2",_detail,(str (1000 + _facing)) select [1,3]];
        };
    };
} else {
    _heading = "MY RESPONSE   /   " + _detail;
    _detail = _answer select 2;
};
if (_prompt) then {
    _heading = "MOVE   /   ARRIVED";
    _detail = "VISR   /   Respond to Move   /   In Position";
};
private _cy = 0.5 + safeZoneH * 0.15;
_occupied pushBack [0.5,_cy,390];
private _fade = 1 - ((1 - _noise) * (1 min (_left / 0.45)) * ([1,0.32] select (cameraView == "GUNNER")));
{
    private _ctrl = _controls select _forEachIndex;
    private _size = [18,25] select _forEachIndex;
    if (ctrlText _ctrl != _x) then {_ctrl ctrlSetText _x};
    _ctrl ctrlSetPosition [0.5 - 240*_sx,_cy + (27*_forEachIndex - 30)*_sy,480*_sx,32*_sy];
    _ctrl ctrlSetFontHeight (_size*_sy);
    _ctrl ctrlSetTextColor _color;
    _ctrl ctrlSetFade _fade;
    _ctrl ctrlShow true;
    _ctrl ctrlCommit 0;
} forEach [_heading,_detail];
