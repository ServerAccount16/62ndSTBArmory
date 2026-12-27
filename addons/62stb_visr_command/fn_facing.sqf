// A top-down dial. Up is camera-forward, independent of pitch or surface depth.
params ["_cursor","_sx"];
private _dx = ((_cursor select 0) - 0.5) / pixelW;
private _dy = (0.5 - (_cursor select 1)) / pixelH;
if (sqrt (_dx^2 + _dy^2) < 24 * _sx / pixelW) exitWith {-1};
private _yaw = (positionCameraToWorld [0,0,0]) getDir (positionCameraToWorld [0,0,10]);
round (360 + _yaw + (_dx atan2 _dy)) mod 360
