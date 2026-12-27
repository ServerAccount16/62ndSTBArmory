// Read the wearer's existing impact timelines. No parallel hit rolls or timers.
// Hard failures: targeting, navigation, communications, critical.
// Display noise: tracker, health, weapon information, squad link.
private _state = [false,false,false,false,0,0,0,0];
// Jammer and emergency power restrictions are independent of cosmetic hit effects.
if (missionNamespace getVariable ["STB_Visr_offline",false]) exitWith {[true,true,true,true,0,0,0,0]};
if (isNil "STB_Visr_impact_frame" || {!STB_Visr_commandDamage} ||
    {!(call STB_Visr_fnc_damageReady)} || {count STB_Visr_impact_tracks != 5}) exitWith {_state};
private _now = CBA_missionTime;
private _severe = 0;
{
    if (_x isNotEqualTo [] && {_now >= (_x select 7)} && {_now < (_x select 1)}) then {
        private _level = _x param [8,1];
        private _noise = STB_Visr_impact_noise select _forEachIndex;
        switch (_forEachIndex) do {
            case 0: {_state set [0,_level >= 2]; _state set [6,_noise]};
            case 1: {_state set [5,_noise]};
            case 2: {_state set [4,_noise]};
            case 3: {_state set [1,_level >= 2]};
            case 4: {_state set [2,_level >= 2]; _state set [7,_noise]};
        };
        if (_level == 3 && {_forEachIndex in [0,4]}) then {_severe = _severe + 1};
    };
} forEach STB_Visr_impact_tracks;
// A severe simultaneous loss of targeting and comms blacks out command overlays.
_state set [3,_severe == 2];
_state
