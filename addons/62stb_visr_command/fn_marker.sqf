disableSerialization;
params ["_mark","_display","_show","_sx","_sy","_color","_occupied","_navigation","_noise"];
_mark params ["_order","_point","_expires","","","","","_facing","_arrival"];
_order params ["_name","","_icon","_slot","_onMe"];
private _air = _slot == "air";
private _bearing = "";
if (_air) then {
    private _azimuth = round ([0,0,0] getDir _point) mod 360;
    _bearing = (str (1000 + _azimuth)) select [1,3];
    _point = (AGLToASL (positionCameraToWorld [0,0,0])) vectorAdd (_point vectorMultiply 1000);
};
private _remaining = _expires - serverTime;
private _key = "STB_Link_controls_" + _slot;
private _controls = uiNamespace getVariable [_key,[]];
if (_controls isEqualTo [] || {isNull (_controls select 0)}) then {
    _controls = [_display ctrlCreate ["RscPicture",-1],_display ctrlCreate ["STB_VisrLabel",-1],_display ctrlCreate ["RscText",-1]];
    if (_slot == "order" && {!_onMe}) then {
        private _tick = _display ctrlCreate ["RscPicture",-1];
        _tick ctrlSetText _icon;
        _controls pushBack _tick;
        if (_facing >= 0) then {
            for "_i" from 1 to ([1,3] select (_name == "Observe")) do {
                private _arrow = _display ctrlCreate ["RscPicture",-1];
                _arrow ctrlSetText "\z\62stb\addons\62stb_visr_command\ui\edge.paa";
                _controls pushBack _arrow;
            };
        };
    };
    if (_slot == "order") then {_controls pushBack (_display ctrlCreate ["STB_VisrLabel",-1])};
    {_x ctrlEnable false} forEach _controls;
    uiNamespace setVariable [_key,_controls];
};
_controls params ["_glyph","_label","_pin"];
{_x ctrlShow _show} forEach [_glyph,_label];
_pin ctrlShow false;
{_x ctrlShow false} forEach (_controls select [3]);
if (!_show) exitWith {};
// The wearer cannot see a world marker on their own helmet. Give self
// actions a compact status with time remaining instead of a 0 m waypoint.
private _screen = if (_onMe) then {
    private _cx = [0.5,0.5 - safeZoneW * 0.20] select (STB_Link_timer isNotEqualTo []);
    if (_slot == "cue") then {_cx = 0.5 + safeZoneW * 0.23};
    if (_slot == "support") then {_cx = 0.5 - safeZoneW * 0.23};
    [_cx,0.5 - safeZoneH * 0.27 + ([0,76] select (_slot == "request")) * _sy]
} else {
    worldToScreen (ASLToAGL _point)
};
private _rx = safeZoneW * 0.39;
private _ry = safeZoneH * 0.34;
private _edge = _screen isEqualTo [];
private _angle = 0;
if (!_edge) then {
    private _dx = (_screen select 0) - 0.5;
    private _dy = (_screen select 1) - 0.5;
    _edge = abs _dx > _rx || {abs _dy > _ry};
    if (_edge) then {
        _angle = (_dx / pixelW) atan2 (-_dy / pixelH);
        private _ratio = (abs _dx / _rx) max (abs _dy / _ry);
        _screen = [0.5 + _dx / _ratio,0.5 + _dy / _ratio];
    };
} else {
    // World projection fails behind the camera. Point toward the shorter turn.
    private _origin = positionCameraToWorld [0,0,0];
    private _right = _origin vectorFromTo (positionCameraToWorld [1,0,0]);
    private _side = [-1,1] select ((_right vectorDotProduct (_point vectorDiff (AGLToASL _origin))) >= 0);
    _angle = 90 * _side;
    _screen = [0.5 + _side * _rx,0.5];
};
_screen params ["_px","_py"];
if (_edge && {_navigation}) exitWith {{_x ctrlShow false} forEach _controls};
// Stack overlapping symbols and keep a small dot at the exact surface hit.
private _spacing = ([88,108] select (call STB_Link_orderIndex >= 0))*_sy;
private _anchorX = _px;
private _step = [-1,1] select (_py < 0.5);
private _labelY = _py;
if (STB_Link_logArea isNotEqualTo []) then {
    STB_Link_logArea params ["_left","_top","_right","_bottom"];
    private _half = ([142,270] select (_slot == "order"))*_sx;
    if (_px + _half > _left && {_px - _half < _right} && {_py > _top - 75*_sy} && {_py < _bottom + 50*_sy}) then {
        _step = [-1,1] select (_py >= (_top + _bottom)/2);
        _labelY = [_top - 75*_sy,_bottom + 50*_sy] select (_step > 0);
    };
};
for "_i" from 1 to count _occupied do {
    private _hit = _occupied findIf {abs ((_x select 0) - _px) < (_x param [2,390])*_sx && {abs ((_x select 1) - _labelY) < _spacing - pixelH}};
    if (_hit < 0) exitWith {};
    // Step past the occupied row, even if the marker began just inside its boundary.
    _labelY = ((_occupied select _hit) select 1) + _step * _spacing;
};
// Dense reports can exhaust a vertical stack. Search nearby lanes rather
// than pushing the next label off-screen or through the squad roster.
if (abs (_labelY - 0.5) > _ry + pixelH) then {
    private _side = [1,-1] select (_px > 0.5);
    private _found = false;
    private _limit = floor (_ry / _spacing);
    private _lanes = [0,1,-1,2,-2,3,-3];
    {
        private _candidate = _anchorX + _side*_x*300*_sx;
        if (abs (_candidate - 0.5) <= _rx + pixelW) then {
            for "_row" from 0 to (2*_limit) do {
                private _y = 0.5 + _step * (_row - _limit) * _spacing;
                private _free = _occupied findIf {
                    abs ((_x select 0) - _candidate) < (_x param [2,390])*_sx &&
                    {abs ((_x select 1) - _y) < _spacing - pixelH}
                } < 0;
                if (_free && {STB_Link_logArea isNotEqualTo []}) then {
                    STB_Link_logArea params ["_left","_top","_right","_bottom"];
                    _free = _candidate + 142*_sx <= _left || {_candidate - 142*_sx >= _right} ||
                        {_y <= _top - 75*_sy} || {_y >= _bottom + 50*_sy};
                };
                if (_free) exitWith {_px = _candidate; _labelY = _y; _found = true};
            };
        };
        if (_found) exitWith {};
    } forEach _lanes;
    if (!_found) then {_labelY = _py};
};
_occupied pushBack [_px,_labelY,[288,412] select (_slot == "order")];
if ((_py != _labelY || {_px != _anchorX}) && {!_edge} && {!_onMe}) then {
    _pin ctrlSetPosition [_anchorX-2*_sx,_py-2*_sy,4*_sx,4*_sy];
    _pin ctrlSetBackgroundColor _color;
    _pin ctrlShow true;
};
_py = _labelY;
private _path = [_icon,"\z\62stb\addons\62stb_visr_command\ui\edge.paa"] select _edge;
if (ctrlText _glyph != _path) then {_glyph ctrlSetText _path};
private _size = [42,32] select _edge;
private _navigating = !_navigation && {_slot == "order"} && {!_onMe};
if (_navigating) then {
    if (STB_Link_scaleOrders && {!_edge}) then {
        _size = linearConversion [10,200,(eyePos player) vectorDistance _point,46,30,true];
    };
    private _elapsed = serverTime - _arrival;
    if (_arrival >= 0 && {_elapsed < 1.2}) then {
        _size = _size + 6 * (sin (150 * _elapsed))^2;
    };
    [_controls,_point,_facing,_px,_py,_sx,_sy,_edge] call STB_Link_fnc_navigation;
};
_glyph ctrlSetPosition [_px - _size*_sx/2,_py - _size*_sy/2,_size*_sx,_size*_sy];
_glyph ctrlSetAngle [_angle,0.5,0.5];
private _short = switch (_slot) do {
    case "ccp": {"CCP"};
    case "lz": {"LZ"};
    case "explosives": {"SUSPECT EXPLOSIVES"};
    case "support": {["RESUPPLY","EXTRACTION"] select (_name == "Extraction Requested")};
    default {toUpper _name};
};
private _text = if (_onMe) then {
    format ["%1   %2 s",_short,ceil _remaining]
} else {
    if (_navigation) then {_short} else {
        if (_air) then {format ["AIRCRAFT   BRG %1",_bearing]} else {
            format ["%1   %2 m",_short,round ((eyePos player) vectorDistance _point)]
        }
    }
};
// Keep the response with its original marker after the notification fades.
private _width = 284;
if (_navigating) then {
    private _dz = round ((_point select 2) - ((getPosASL player) select 2));
    if (abs _dz >= 3) then {
        _text = _text + format ["   %1 %2 m",["DN","UP"] select (_dz > 0),abs _dz];
    };
    if (_facing >= 0) then {
        _text = _text + "   DIR " + ((str (1000 + _facing)) select [1,3]);
    };
};
if (_slot == "order") then {
    if ((_mark select 12) != "") then {
        if (_onMe) then {_text = toUpper _name};
        _text = (_mark select 12) + "   " + _text;
    };
    private _response = (_mark select 6) select 2;
    _text = _text + "   /   " + toUpper ((_mark select 9) select 1);
    _width = 540;
    private _summary = (_mark select 6) select 5;
    if (_summary != "") then {
        private _tally = _controls select -1;
        if (ctrlText _tally != _summary) then {_tally ctrlSetText _summary};
        _tally ctrlSetPosition [_px-240*_sx,_labelY + (_size/2+25)*_sy,480*_sx,21*_sy];
        _tally ctrlSetFontHeight (17*_sy);
        _tally ctrlShow true;
    };
    if (_response isNotEqualTo [] && {_summary == ""} && {player in ((_mark select 9) select 2)}) then {
        _text = _text + "   /   " + (_response select 0);
    };
};
if (ctrlText _label != _text) then {_label ctrlSetText _text};
_label ctrlSetPosition [_px - _width*_sx/2,_labelY + _size*_sy/2,_width*_sx,26*_sy];
_label ctrlSetFontHeight (19*_sy);
private _fade = 1 - ((1 - _noise) * (1 min (_remaining / 3)) * ([1,0.32] select (cameraView == "GUNNER")));
{
    _x ctrlSetTextColor _color;
    _x ctrlSetFade _fade;
    _x ctrlCommit 0;
} forEach _controls;
