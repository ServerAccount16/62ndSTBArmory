// FiredMan also runs for observed shooters. Only adjust the firing player's
// local round, once, and leave attached optics to their own zeroing.
params ["_unit", "_weapon", "", "", "", "", "_round"];
if (!hasInterface || {_unit != player} || {!local _unit} || {isNull _round} || {!local _round}) exitWith {};
if ((primaryWeapon _unit) != _weapon || {((primaryWeaponItems _unit) param [2, ""]) != ""}) exitWith {};

private _range = currentZeroing _unit;
// Low-arc elevation differences from 100 m, in degrees. TCP HE reference:
// 76 m/s, airFriction -0.001, gravity 9.81. Other loads use the same scale.
private _delta = switch (_range) do {
    case 50: {-2.72};
    case 75: {-1.38};
    case 150: {2.96};
    case 200: {6.25};
    case 300: {14.38};
    case 400: {28.93};
    default {0};
};
if (_delta == 0) exitWith {};

// Rotate the existing velocity in its vertical plane. Preserve projectile
// identity, speed, horizontal heading and the shooter's movement.
private _motion = velocity _unit;
private _v = (velocity _round) vectorDiff _motion;
_v params ["_xSpeed", "_ySpeed", "_zSpeed"];
private _horizontal = sqrt (_xSpeed * _xSpeed + _ySpeed * _ySpeed);
if (_horizontal < 0.01) exitWith {};
private _scale = cos _delta - (_zSpeed / _horizontal) * sin _delta;
if (_scale <= 0) exitWith {};
private _vertical = _horizontal * sin _delta + _zSpeed * cos _delta;
_round setVelocity (_motion vectorAdd [_xSpeed * _scale, _ySpeed * _scale, _vertical]);
