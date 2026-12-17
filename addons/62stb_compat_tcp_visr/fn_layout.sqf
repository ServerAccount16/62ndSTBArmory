disableSerialization;
params ["_display","_rgba","_role","_demo"];
{ctrlDelete _x} forEach (allControls _display);
private _assistant = _role == 2;
private _prompt = _role == 4;
private _alpha = _rgba select 3;
// Fit the 1920x1080 reference in the safe area. Keep the bottom inset on taller screens.
private _unit = (safeZoneH / (1080 * pixelH)) min (safeZoneW / (1920 * pixelW));
private _sx = pixelW * _unit * STB_Visr_scale;
private _sy = pixelH * _unit * STB_Visr_scale;
private _cx = safeZoneX + safeZoneW / 2;
private _cy = safeZoneY + safeZoneH - (95 - STB_Visr_offset) * pixelH * _unit;
private _make = {
    params ["_xPos","_yPos","_w","_h","_content","_color",["_font",0]];
    private _ctrl = _display ctrlCreate [["RscPicture","STB_VisrLabel"] select (_font > 0),-1];
    _ctrl ctrlSetPosition [_cx + (_xPos-_w/2)*_sx,_cy + (_yPos-_h/2)*_sy,_w*_sx,_h*_sy];
    if (_font > 0) then {
        _ctrl ctrlSetFontHeight (_font*_sy);
        _ctrl ctrlSetText _content;
    } else {
        _ctrl ctrlSetText format ["\z\62stb\addons\62stb_compat_tcp_visr\ui\%1.paa",_content];
    };
    _ctrl ctrlSetTextColor _color;
    _ctrl ctrlCommit 0;
    _ctrl
};
if (STB_Visr_lines && !_prompt) then {
    private _line = +_rgba;
    _line set [3,0.55*_alpha];
    [0,-21,1024,128,["squad","assistant"] select _assistant,_line] call _make;
};
private _slots = if (_prompt) then {[2]} else {[[0,1,2,3,4,5,6,7],[4,5,6,7]] select _assistant};
_display setVariable ["STB_Visr_view",_role];
_display setVariable ["STB_Visr_ammoOpen",false];
if (!_demo) then {
    private _caption = [0,[-134,-24] select _prompt,480,26,"",_rgba,19] call _make;
    _display setVariable ["STB_Visr_caption",_caption];
};
private _bars = [];
private _liveControls = [];
private _names = [];
_display setVariable ["STB_Visr_namesUntil",0];
{
    private _slot = _x;
    private _pos = (_forEachIndex - ((count _slots)-1)/2) * ([91,160] select _assistant);
    if (count _slots == 8) then {_pos = _pos + ([-16,16] select (_slot >= 4))};
    private _dy = -0.000172 * (_pos^2) - 0.00000000043 * (_pos^4);
    if (_demo && !_prompt) then {
        private _color = +_rgba;
        if (_slot in [5,6]) then {
            _color = (STB_Visr_warn select [0,3]) + [_alpha];
            if (_slot == 6) then {_color = (STB_Visr_down select [0,3]) + [_alpha]};
        };
        private _name = ["AWB","JRK","KIM","FOX","VEGA","NASH","RAY","MOSS"] select _slot;
        private _value = switch _role do {
            case 2: {["4 / 113","1 / 7","3 / 69","5 / 144"] select _forEachIndex};
            case 3: {str ([82,80,93,102,88,124,54,90] select _slot)};
            default {str ([5,4,3,2,4,1,3,5] select _slot)};
        };
        if (_slot in [0,4]) then {[_pos,_dy-55,32,16,"lead",_color] call _make};
        [_pos,_dy-37,84,26,_name,_color,22] call _make;
        [_pos,_dy-17,96,24,_value,_color,20] call _make;
    };
    private _prefix = if (_prompt) then {"r"} else {["s","a"] select _assistant};
    private _mask = _prefix + str _forEachIndex;
    private _edge = [_pos,_dy+1.25,128,32,_mask,[0,0,0,0]] call _make;
    private _rim = [_pos,_dy-1,128,32,_mask,[0,0,0,0]] call _make;
    private _idle = +_rgba;
    _idle set [3,0.56*_alpha];
    private _bar = [_pos,_dy,128,32,_mask,_idle] call _make;
    _bars pushBack [_bar,_slot,_edge,_rim];
    if (!_demo && !_prompt) then {
        private _chevron = controlNull;
        private _shift = [0,19] select (STB_Visr_readout == 5);
        if (_slot in [0,4]) then {_chevron = [_pos,_dy-55+_shift,32,16,"lead",_rgba] call _make};
        private _tagCtrl = [_pos,_dy-37+_shift,84,26,"",_rgba,22] call _make;
        private _valueCtrl = [_pos,_dy-17,90,24,"",_rgba,[20,17] select (STB_Visr_readout == 3)] call _make;
        private _ammo = [_pos,_dy-76+_shift,90,24,"",_rgba,17] call _make;
        _ammo ctrlSetFade 1;
        _ammo ctrlCommit 0;
        // Fade a second text layer independently of telemetry and ready-check updates.
        private _lit = [_pos,_dy-37+_shift,84,26,"",[1,1,1,1],22] call _make;
        _lit ctrlSetFade 1;
        _lit ctrlCommit 0;
        _liveControls pushBack [_slot,_tagCtrl,_valueCtrl,_chevron,_bar,_ammo,_lit];
        // The temporary list sits above the chevrons, grouped by fireteam.
        private _left = if (_assistant) then {-167} else {[-360,26] select (_slot >= 4)};
        private _top = -191 + 24 * (_slot mod 4);
        private _pair = [];
        {
            _x params ["_offset","_width","_font"];
            private _ctrl = _display ctrlCreate ["STB_VisrRosterText",-1];
            _ctrl ctrlSetPosition [_cx+(_left+_offset)*_sx,_cy+_top*_sy,_width*_sx,24*_sy];
            _ctrl ctrlSetFontHeight (_font*_sy);
            _ctrl ctrlSetFade 1;
            _ctrl ctrlCommit 0;
            _pair pushBack _ctrl;
        } forEach [[0,92,18],[94,240,20]];
        _names pushBack _pair;
    };
} forEach _slots;
_display setVariable ["STB_Visr_liveControls",_liveControls];
_display setVariable ["STB_Visr_names",_names];
_display setVariable ["STB_Visr_bars",_bars];
_display setVariable ["STB_Visr_palette",_rgba];
diag_log format ["62nd VISR: role %1, %2, scale %3, offset %4, demo %5",_role,getResolution,STB_Visr_scale,STB_Visr_offset,_demo];
