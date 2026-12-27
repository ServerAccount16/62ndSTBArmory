disableSerialization;
params ["_display","_fraction","_down",["_handoff",false],["_restart",false]];
(_display getVariable "rim") params ["_rims","_windows","_arcs","_labels","_cx","_sx"];
private _p = (_fraction max 0) min 1;
private _light = if (_down) then {1-_p} else {(_p*6) min 1};
private _travel = if (_down) then {1-_p} else {((_p-0.07)/0.93) max 0};
// Ease the base rim out as TCP fades in. Keep the traveling highlights separate.
private _mix = if (_handoff) then {((_p-0.5)/0.4 max 0) min 1} else {0};
private _blend = 1 - _mix*_mix*(3-2*_mix);
{
    _x ctrlSetFade (1 - _light*0.4*_blend);
    _x ctrlCommit 0;
} forEach _rims;
{
    _x params ["_clip","_strip","_rect","_side"];
    _rect params ["_left","_top","_width","_height"];
    private _span = _width*0.075;
    private _offset = (_width-_span)/2 * (1+_side*_travel);
    _clip ctrlSetPosition [_left+_offset,_top,_span,_height];
    _strip ctrlSetPosition [-_offset,0,_width,_height];
    _clip ctrlSetFade (1 - (if (_down) then {1-_p^4} else {_light*(1-_p^8)}));
    _strip ctrlCommit 0;
    _clip ctrlCommit 0;
} forEach _windows;
if (_down) exitWith {};
private _sweep = ((_p-0.04)/0.92 max 0) min 1;
{
    private _pos = ctrlPosition _x;
    _pos set [0,_cx+(([-1,1] select _forEachIndex)*(96+770*_sweep)-64)*_sx];
    _x ctrlSetPosition _pos;
    _x ctrlSetFade (1-0.52*sin (180*_sweep));
    _x ctrlCommit 0;
} forEach _arcs;
if (_restart) exitWith {};
private _phase = ["OPTICS","BIOMETRICS","DATALINK","ONLINE"] select (floor (_p*3.6) min 3);
private _status = _labels select 1;
if (ctrlText _status != _phase) then {_status ctrlSetText _phase};
{
    _x ctrlSetFade (1 - _light*(((1-_p)*8) min 1));
    _x ctrlCommit 0;
} forEach _labels;
