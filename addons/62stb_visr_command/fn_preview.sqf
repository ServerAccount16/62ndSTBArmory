disableSerialization;
private _display = uiNamespace getVariable ["STB_Link_dialog",displayNull];
if (isNull _display) exitWith {};
private _choice = _display getVariable "choice";
private _buttons = _display getVariable "buttons";
private _order = _display getVariable "order";
_order params ["_name"];
if (count _order > 5) then {_name = format ["ADD %1  /  %2",count STB_Link_plan + 1,_name]};
(_display getVariable "widgets") params ["_glyph","_caption","_help","_sx","_sy"];
private _color = call STB_Link_textColor;
private _arrows = _display getVariable "arrows";
{_x ctrlShow false} forEach _arrows;
_help ctrlSetTextColor _color;
if (!(call STB_Link_active) || {visibleMap} || {STB_Visr_mode == 0} || {cameraOn != player} ||
    {!isNull objectParent player} || {(_display getVariable "wearer") isNotEqualTo [player,headgear player,goggles player]}) then {
    _choice = "cancel";
    _display setVariable ["choice",_choice];
};
(call STB_Link_fnc_faults) params ["_targeting","_navigation","_comms","_critical","","","_noise"];
// Keep the modal mouse guard until the player releases or cancels. A click
// accepted just before impact must never turn into an order after recovery.
if (_choice != "cancel" && {_targeting || {_comms}}) exitWith {
    _display setVariable ["choice",""];
    _display setVariable ["point",[]];
    _display setVariable ["anchor",[]];
    _display setVariable ["bearing",-1];
    _glyph ctrlShow false;
    _caption ctrlSetTextColor (call STB_Link_errorColor);
    private _reason = ["TARGETING OFFLINE","TACTICAL LINK OFFLINE"] select _comms;
    _caption ctrlSetText ([_reason,"COMMAND SYSTEM OFFLINE"] select _critical);
    _help ctrlSetText "Wait for recovery       RMB  Cancel";
};
if (_choice != "") exitWith {
    _glyph ctrlShow false;
    _caption ctrlSetTextColor _color;
    _caption ctrlSetText ([toUpper _name,"CANCELLED"] select (_choice == "cancel"));
    _help ctrlSetText "Release mouse buttons";
    if (_buttons isNotEqualTo [] || {diag_tickTime < (_display getVariable ["release",0])}) exitWith {};
    if (_choice == "anchor") exitWith {
        _display setVariable ["anchor",_display getVariable "point"];
        _display setVariable ["choice",""];
        _display setVariable ["ready",diag_tickTime + 0.1];
        setMousePosition [0.5,0.5];
    };
    if (_choice == "confirm") then {
        [_order,_display getVariable "point",_display getVariable ["bearing",-1],false,_display getVariable "audience"] call STB_Link_fnc_place;
    };
    _display closeDisplay 1;
};
private _cursor = getMousePosition;
_glyph ctrlShow true;
_glyph ctrlSetFade _noise;
if ((_display getVariable "anchor") isNotEqualTo []) exitWith {
    _glyph ctrlSetPosition [0.5-24*_sx,0.5-24*_sy,48*_sx,48*_sy];
    _glyph ctrlSetTextColor _color;
    _glyph ctrlCommit 0;
    _caption ctrlSetTextColor _color;
    private _bearing = [_cursor,_sx] call STB_Link_fnc_facing;
    _caption ctrlSetText format ["%1    /    UP = FORWARD",toUpper _name];
    _help ctrlSetText "Move cursor to choose direction       RMB  Cancel";
    if (_bearing < 0) exitWith {};
    private _yaw = (positionCameraToWorld [0,0,0]) getDir (positionCameraToWorld [0,0,10]);
    private _sector = (_order select 0) == "Observe";
    {
        private _ctrl = _arrows select _forEachIndex;
        private _angle = _bearing - _yaw + _x;
        private _size = [20,40] select (_x == 0);
        _ctrl ctrlSetPosition [0.5+(80*sin _angle-_size/2)*_sx,0.5-(80*cos _angle+_size/2)*_sy,_size*_sx,_size*_sy];
        _ctrl ctrlSetAngle [_angle,0.5,0.5];
        _ctrl ctrlSetTextColor _color;
        _ctrl ctrlSetFade _noise;
        _ctrl ctrlShow true;
        _ctrl ctrlCommit 0;
    } forEach ([[0],[0,-30,30]] select _sector);
    private _label = ["DIR " + ((str (1000 + _bearing)) select [1,3]),"NAV OFFLINE"] select _navigation;
    _caption ctrlSetText format ["%1    /    %2%3",toUpper _name,_label,["","    /    60 DEG SECTOR"] select _sector];
    _help ctrlSetText "Up = forward      LMB  Confirm      RMB  Cancel";
};
private _point = [_cursor,_order] call STB_Link_fnc_target;
private _valid = _point isNotEqualTo [];
private _tint = if (_valid) then {_color} else {call STB_Link_errorColor};
_glyph ctrlSetTextColor _tint;
_glyph ctrlSetPosition [(_cursor select 0)-24*_sx,(_cursor select 1)-24*_sy,48*_sx,48*_sy];
_glyph ctrlCommit 0;
_caption ctrlSetTextColor _tint;
private _label = "NO SURFACE";
if (_valid && {(_order select 3) != "air"}) then {
    private _bearing = round ((getPosASL player) getDir _point) mod 360;
    private _digits = str (1000 + _bearing);
    _label = if (_navigation) then {"NAV OFFLINE"} else {
        format ["%1 m     BRG %2",round ((eyePos player) vectorDistance _point),_digits select [1,3]]
    };
};
if ((_order select 3) == "air") then {
    private _azimuth = round ([0,0,0] getDir _point) mod 360;
    _label = ["BRG " + ((str (1000 + _azimuth)) select [1,3]) + "   /   DIRECTION ONLY","NAV OFFLINE"] select _navigation;
};
_caption ctrlSetText format ["%1     /     %2",toUpper _name,_label];
_help ctrlSetText (["Aim at a surface      RMB  Cancel","LMB  Confirm       RMB  Cancel"] select _valid);
if (_valid && {_display getVariable "directional"}) then {
    _help ctrlSetText "LMB  Set point       Next: direction       RMB  Cancel";
};
