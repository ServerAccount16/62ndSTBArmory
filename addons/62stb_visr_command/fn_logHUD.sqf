disableSerialization;
params ["_args","_handle"];
_args params ["_owner","_group"];
private _controls = uiNamespace getVariable ["STB_Link_logControls",[]];
private _left = STB_Link_logUntil - diag_tickTime;
private _history = call STB_Link_history;
STB_Link_logArea = [];
if (_left <= 0 || {_owner != player} || {_group != group player} || {_history isEqualTo []} ||
    {!(call STB_Link_active)} || {STB_Visr_mode == 0}) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
    STB_Link_logHandle = -1;
    STB_Link_logUntil = -1;
    {ctrlDelete _x} forEach _controls;
    uiNamespace setVariable ["STB_Link_logControls",nil];
};
private _display = findDisplay 46;
(call STB_Link_fnc_faults) params ["","","","_critical","","","","_noise"];
if (isNull _display || {_critical} || {dialog} || {visibleMap} || {cameraOn != player} || {STB_Link_scan isNotEqualTo []}) exitWith {
    {if (!isNull _x) then {_x ctrlShow false}} forEach _controls;
};
private _widths = [100,75,164,142,148,91];
private _rows = [["TIME","FROM","ORDER","TARGET","STATUS","REPLY"]] + _history;
private _scale = ((safeZoneH / pixelH / 1080) min (safeZoneW / pixelW / 1920)) * STB_Visr_scale;
_scale = _scale min (safeZoneW / pixelW * 0.42 / 720);
private _sx = pixelW * _scale;
private _sy = pixelH * _scale;
private _x0 = safeZoneX + safeZoneW * 0.054;
private _y0 = 0.5 - 90*_sy;
if (STB_Link_timer isNotEqualTo []) then {
    _y0 = _y0 max (0.5 - safeZoneH*0.105 + 44*_sy);
};
STB_Link_logArea = [_x0,_y0,_x0 + 720*_sx,_y0 + 30*count _rows*_sy];
private _color = call STB_Link_textColor;
private _fade = 1 - ((1 - _noise) * (1 min (_left / 0.4)));
{
    private _row = _forEachIndex;
    private _cx = _x0;
    private _dim = [0.18,0] select (_row == 1 || {_row == 0});
    {
        private _i = _row*6 + _forEachIndex;
        private _ctrl = _controls param [_i,controlNull];
        if (isNull _ctrl) then {
            _ctrl = _display ctrlCreate ["STB_VisrRosterText",-1];
            _ctrl ctrlEnable false;
            _controls set [_i,_ctrl];
        };
        private _w = (_widths select _forEachIndex)*_sx;
        _ctrl ctrlSetPosition [_cx,_y0+30*_row*_sy,_w,28*_sy];
        _ctrl ctrlSetFontHeight (([20,16] select (_row == 0))*_sy);
        if (ctrlText _ctrl != _x) then {_ctrl ctrlSetText _x};
        _ctrl ctrlSetTextColor _color;
        _ctrl ctrlSetFade (_fade max _dim);
        _ctrl ctrlShow true;
        _ctrl ctrlCommit 0;
        _cx = _cx + _w;
    } forEach _x;
} forEach _rows;
uiNamespace setVariable ["STB_Link_logControls",_controls];
