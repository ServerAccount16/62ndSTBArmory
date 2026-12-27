disableSerialization;
params ["_controls","_point","_facing","_px","_py","_sx","_sy","_edge"];
private _yaw = (positionCameraToWorld [0,0,0]) getDir (positionCameraToWorld [0,0,10]);
// Keep facing separate from the off-screen travel arrow.
if (_facing >= 0 && {!_edge}) then {
    {
        private _angle = _facing - _yaw + ([0,-30,30] select _forEachIndex);
        private _size = [13,27] select (_forEachIndex == 0);
        private _cx = _px + (65 + 23*sin _angle)*_sx;
        private _cy = _py - (9 + 23*cos _angle)*_sy;
        _x ctrlSetPosition [_cx-_size*_sx/2,_cy-_size*_sy/2,_size*_sx,_size*_sy];
        _x ctrlSetAngle [_angle,0.5,0.5];
        _x ctrlShow true;
    } forEach (_controls select [4,count _controls - 5]);
};
// TCP renders three compass repeats. Read the live strip without changing it.
private _bar = uiNamespace getVariable ["TCP_VISR_HEALTHBAR_CTRLGROUP",controlNull];
if (isNull _bar || {player distance2D _point < 1}) exitWith {};
private _group = (ctrlParent _bar) displayCtrl 1000;
if (isNull _group || {!ctrlShown _group} || {ctrlFade _group >= 1}) exitWith {};
(ctrlPosition _group) params ["_left","_top","_width","_height"];
private _strip = _group controlsGroupCtrl 6701;
private _span = if (isNull _strip) then {2.5 * _width} else {((ctrlPosition _strip) select 2) / 3};
private _delta = (((player getDir _point) - _yaw + 540) mod 360) - 180;
private _offset = _delta * _span / 360;
if (_span <= 0 || {abs _offset + 11*_sx > _width/2}) exitWith {};
private _tick = _controls select 3;
_tick ctrlSetPosition [_left+_width/2+_offset-11*_sx,_top+_height,22*_sx,22*_sy];
_tick ctrlShow true;
