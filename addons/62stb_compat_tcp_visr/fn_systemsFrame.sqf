disableSerialization;
params ["","_handle"];
private _display = uiNamespace getVariable ["STB_Visr_systemDisplay",displayNull];
if (isNull _display || {_handle >= 0 && {_handle != (_display getVariable ["anim",-1])}}) exitWith {
    if (_handle >= 0) then {[_handle] call CBA_fnc_removePerFrameHandler};
};
private _view = (_display getVariable "layout") select 0;
(_display getVariable "parts") params ["_lines","_bars","_start"];
(_display getVariable "readout") params ["_rows","_flags","_ink","_warn"];
private _tint = _ink call BIS_fnc_colorRGBAtoHTML;
private _amber = _warn call BIS_fnc_colorRGBAtoHTML;
private _scale = ((safeZoneH / (1080*pixelH)) min (safeZoneW / (1920*pixelW))) * (STB_Visr_scale min 1.25);
private _sx = pixelW * _scale;
private _sy = pixelH * _scale;
private _age = CBA_missionTime - _start;
private _line = {
    params ["_index","_y","_text",["_alpha",1],["_width",600]];
    private _ctrl = _lines select _index;
    if ((_ctrl getVariable ["last",""]) != _text) then {
        _ctrl ctrlSetStructuredText parseText format ["<t font='RobotoCondensed' shadow='2' color='%1'>%2</t>",_tint,_text];
        _ctrl setVariable ["last",_text];
    };
    _ctrl ctrlSetFontHeight (22*_sy);
    _ctrl ctrlSetPosition [0.5 - _width*_sx/2,_y,_width*_sx,42*_sy];
    _ctrl ctrlSetFade (1 - _alpha);
    _ctrl ctrlCommit 0;
};
if (_view == 0) exitWith {
    [0,safeZoneY + safeZoneH*0.78,format ["<t align='center' color='%1'>%2</t>",_amber,_flags],1,1000] call _line;
};
if (_view == 2) exitWith {
    // Collapse toward the centre, then scan outward over the actual helmet outline.
    private _p = ((1 - (STB_Visr_rebootEnd - CBA_missionTime)/4) max 0) min 1;
    private _rise = ((_p - 0.16)/0.84) max 0;
    if (_p < 0.16) then {
        [_display,_p/0.16,true] call STB_Visr_fnc_rimFrame;
    } else {
        [_display,_rise,false,true,true] call STB_Visr_fnc_rimFrame;
    };
    private _step = (floor (_p*4)) min 3;
    private _phase = ["POWER DOWN","DISPLAY TEST","SENSOR TEST","LINK CHECK"] select _step;
    private _id = _display getVariable "wearerTag";
    private _y = 0.5 + 84*_sy;
    [0,_y,format ["<t align='center'>%1    /    VISR RESTART</t>",_id],1,460] call _line;
    [1,_y + 57*_sy,format ["<t align='center'>%1    /    %2%3</t>",_phase,floor (_p*100),"%"],1,460] call _line;
    {
        private _lit = _p * count _bars - _forEachIndex;
        private _height = [4,10] select (_lit > 0 && {_lit < 1});
        private _color = +_ink;
        _color set [3,(_ink select 3) * ([0.18,1] select (_lit > 0))];
        _x ctrlSetBackgroundColor _color;
        _x ctrlSetPosition [0.5 + (_forEachIndex*16 - 192)*_sx,_y + (42 - _height/2)*_sy,13*_sx,_height*_sy];
        _x ctrlCommit 0;
    } forEach _bars;
};
// Each row falls behind the preceding one. Resolve its scrambled digits into
// live status only as the row reaches its final baseline.
private _top = safeZoneY + safeZoneH*0.235;
{
    _x params ["_name","_status","_bad"];
    private _i = _forEachIndex;
    private _t = ((_age - _i*0.145)/0.53 max 0) min 1;
    private _y = _top + (_i*34 + ([0,12] select (_i > 0)) - 82*(1-_t)^2)*_sy;
    private _color = [_tint,_amber] select _bad;
    if (_t < 1) then {
        private _digits = "";
        for "_k" from 0 to 6 do {
            _digits = _digits + ("0123456789ABCDEF" select [((floor (_age*18))*7 + _i*11 + _k*5) mod 16,1]);
        };
        _status = _digits;
        _color = _tint;
        _name = _name select [0,ceil (count _name * _t)];
    };
    [_i,_y,format ["%1<t align='right' color='%2'>%3</t>",_name,_color,_status],(_t*3) min 1] call _line;
} forEach _rows;
private _beam = _bars select 0;
private _light = +_ink;
_light set [3,(_ink select 3) * (0.45 + 0.5 * sin (180 * (_age min 1)))];
_beam ctrlSetBackgroundColor _light;
private _span = 600 * ((_age * 2.4) min 1);
_beam ctrlSetPosition [0.5 - _span*_sx/2,_top + 35*_sy,_span*_sx,2*_sy];
_beam ctrlCommit 0;
if (_age >= 1.26 && {_handle >= 0}) then {
    [_handle] call CBA_fnc_removePerFrameHandler;
    _display setVariable ["anim",nil];
};
