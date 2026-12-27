// Compatibility for existing mission scripts. Normal recovery uses Reboot VISR.
if (!hasInterface || {!alive player} || {headgear player == ""}) exitWith {false};
private _key = "STB_Visr_faults_" + headgear player;
private _faults = +(player getVariable [_key,[0,0]]);
if ((_faults select 0) >= 0) exitWith {false};
_faults set [0,0];
player setVariable [_key,_faults];
true
