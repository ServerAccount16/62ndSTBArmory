params ["_action","_execute"];
if (!(call STB_Visr_systemAvailable) || {STB_Visr_rebootEnd > 0}) exitWith {false};
private _allowed = switch (_action) do {
    case "normal": {STB_Visr_manual && {!STB_Visr_auto}};
    case "emergency": {!STB_Visr_manual && {!STB_Visr_auto}};
    default {true};
};
if (!_execute || !_allowed) exitWith {_allowed};
call STB_Visr_fnc_sync;
switch (_action) do {
    case "diagnostics": {
        STB_Visr_diagEnd = [CBA_missionTime + 12,0] select (STB_Visr_diagEnd > CBA_missionTime);
    };
    case "reboot": {
        STB_Visr_rebootSnapshot = +(player getVariable ["STB_Visr_faults_" + headgear player,[0,0]]);
        STB_Visr_diagEnd = 0;
        STB_Visr_rebootEnd = CBA_missionTime + 4;
        [true] call STB_Visr_fnc_powerTone;
    };
    default {
        STB_Visr_manual = _action == "emergency";
        STB_Visr_diagEnd = 0;
    };
};
call STB_Visr_fnc_sync;
true
