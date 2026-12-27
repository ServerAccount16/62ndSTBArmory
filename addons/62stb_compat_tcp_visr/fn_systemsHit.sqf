// Per wearer and headgear class. Arma does not expose unique helmet item IDs.
// 0 = healthy, positive = outage deadline, -1 = degraded until reboot.
params ["_level","_targets"];
if (_level < 2 || {!STB_Visr_extendedFaults}) exitWith {};
private _key = "STB_Visr_faults_" + headgear player;
private _faults = +(player getVariable [_key,[0,0]]);
private _targetsHit = [0,1] select {([2,4] select _x) in _targets};
// A repeated hit can leave exactly the same fault value. Exclude the affected
// slot from this restart even when its value still matches the original.
if (STB_Visr_rebootEnd > 0) then {
    {STB_Visr_rebootSnapshot set [_x,0]} forEach _targetsHit;
};
private _affected = _targetsHit select {(_faults select _x) >= 0};
if (_affected isEqualTo []) exitWith {};
private _degraded = [-1,selectRandom _affected] select (_level == 3);
{
    _faults set [_x,[CBA_missionTime + 30,-1] select (_x == _degraded)];
} forEach _affected;
player setVariable [_key,_faults];
