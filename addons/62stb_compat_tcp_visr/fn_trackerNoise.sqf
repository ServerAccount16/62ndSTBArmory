// TCP's map is centred at [0,0] in camera-relative metres. Never sample real targets.
disableSerialization;
params ["_map"];
private _now = CBA_missionTime;
private _index = uiNamespace getVariable ["TCP_VISR_MOTIONTRACKER_RANGEINDEX",0];
private _ranges = missionNamespace getVariable ["TCP_VISR_MOTIONTRACKER_RANGES","[25]"];
private _range = _map getVariable ["STB_Visr_echoRange",[]];
if (_range isEqualTo [] || {(_range select 0) != _index} || {(_range select 1) != _ranges}) then {
    _range = [_index,_ranges,(parseSimpleArray _ranges) param [_index,25]];
    _map setVariable ["STB_Visr_echoRange",_range];
};
private _radius = (_range select 2) max 1;
private _echo = _map getVariable ["STB_Visr_echo",[]];
if (_echo isEqualTo [] || {_now >= (_echo select 0)}) then {
    _echo = [_now + 2.2 + random 3.8,_now,random 360,0.22 + random 0.49,selectRandom [-1,1],0.65 + random 0.7];
    _map setVariable ["STB_Visr_echo",_echo];
};
_echo params ["","_start","_bearing","_distance","_side","_duration"];
private _age = _now - _start;
// Short horizontal tears confined to the tracker disc, independent of frame rate.
private _tick = floor (_age * 18);
if ((_age < 0.32 || {(_tick mod 31) < 3}) && {STB_Visr_damageLines > 0}) then {
    private _tear = [
        profileNamespace getVariable ["IGUI_TEXT_RGB_R",0.87],
        profileNamespace getVariable ["IGUI_TEXT_RGB_G",1],
        profileNamespace getVariable ["IGUI_TEXT_RGB_B",1],
        (profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]) * 0.42 * STB_Visr_damageLines
    ];
    for "_i" from 0 to 4 do {
        private _y = 0.62 * sin (_bearing + 53 * _tick) + _i * 0.038;
        private _x0 = 0.36 * sin (_tick * 29 + _i * 75) - 0.15;
        _map drawLine [[_radius*_x0,_radius*_y],[_radius*(_x0 + 0.28),_radius*_y],_tear];
    };
};
if (!STB_Visr_falseReturns || {_age >= _duration}) exitWith {};
private _heading = positionCameraToWorld [0,0,0] getDir positionCameraToWorld [0,0,10];
private _dir = _bearing - _heading + _side * _age * 9;
private _d = _radius * (_distance + 0.07 * _age);
private _size = (600 / _radius) max 5 min 30;
private _ink = +(missionNamespace getVariable ["TCP_VISR_MOTIONTRACKER_UNKNOWN_COLOR",[1,0.8,0.4,1]]);
_ink set [3,(0.75 * sin (180 * _age / _duration)) * ([1,0.25] select ((_tick mod 5) == 1))];
_map drawIcon ["TCP_iconCircle",_ink,[_d * sin _dir,_d * cos _dir,0],_size,_size,0];
