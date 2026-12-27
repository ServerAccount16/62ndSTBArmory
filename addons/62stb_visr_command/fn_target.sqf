// Pointer coordinates -> first visible solid surface, stored in ASL.
params ["_screen","_spec"];
private _start = AGLToASL (positionCameraToWorld [0,0,0]);
private _ray = vectorNormalized (screenToWorldDirection _screen);
// Aircraft reports record a world direction even when the pointer is over sky.
if ((_spec select 3) == "air") exitWith {_ray};
private _end = _start vectorAdd (_ray vectorMultiply (viewDistance min 2000));
private _hits = lineIntersectsSurfaces [_start,_end,player,objNull,true,1,"VIEW","FIRE"];
if (_hits isEqualTo []) exitWith {[]};
private _point = (_hits select 0) select 0;
if (_point vectorDistance _start < 0.5 || {_point select 2 < 0 && {surfaceIsWater _point}}) exitWith {[]};
_point
