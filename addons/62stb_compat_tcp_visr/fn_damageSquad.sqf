// Re-read the overlay on each step. Layout changes replace its controls.
// Move seats offscreen during signal loss so TRE and roster fades stay live.
disableSerialization;
params ["_noise","_shift","_finish"];
private _hud = uiNamespace getVariable ["STB_Visr_display",displayNull];
if (isNull _hud) exitWith {[0,0,0,0]};
private _cx = safeZoneX + safeZoneW / 2;
private _minX = safeZoneX + safeZoneW;
private _minY = safeZoneY + safeZoneH;
private _maxX = safeZoneX;
private _maxY = safeZoneY;
{
    private _rect = _x getVariable ["STB_Visr_impact_origin",[]];
    if (_rect isEqualTo [] && {!_finish}) then {
        _rect = ctrlPosition _x;
        _x setVariable ["STB_Visr_impact_origin",_rect];
    };
    if (_rect isNotEqualTo []) then {
        _rect params ["_sx","_sy","_sw","_sh"];
        private _center = _sx + _sw / 2;
        private _side = [-1,1] select (_center >= _cx);
        private _offset = _shift * safeZoneW * 0.017 * _side;
        if (_noise > 0.68) then {_offset = 2 * safeZoneW};
        if (_finish) then {_offset = 0; _x setVariable ["STB_Visr_impact_origin",nil]};
        _x ctrlSetPositionX (_sx + _offset);
        _x ctrlCommit 0;
        if (ctrlShown _x && {ctrlFade _x < 1}) then {
            _minX = _minX min _sx;
            _minY = _minY min _sy;
            _maxX = _maxX max (_sx + _sw);
            _maxY = _maxY max (_sy + _sh);
        };
    };
} forEach (allControls _hud);
[_minX,_minY,0 max (_maxX - _minX),0 max (_maxY - _minY)]
