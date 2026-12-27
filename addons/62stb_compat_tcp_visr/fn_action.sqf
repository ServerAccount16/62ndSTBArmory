/* Same eligibility and dispatch for ACE and keybinds. */
disableSerialization;
params ["_action",["_execute",false]];
if (_action in ["diagnostics","reboot","emergency","normal"]) exitWith {[_action,_execute] call STB_Visr_fnc_systemsAction};
if (STB_Visr_offline) exitWith {false};
private _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
if (isNull _display || {STB_Visr_mode == 0} || {!alive player} ||
    {!(player getVariable ["TCP_VISR_ACTIVE",false])} || {player getVariable ["ACE_isUnconscious",false]}) exitWith {false};
private _role = _display getVariable ["STB_Visr_view",0];
private _checking = STB_Visr_check isNotEqualTo [];
private _allowed = switch (_action) do {
    case "names": {_role in [1,2,3]};
    case "ammo";
    case "detail": {_role in [1,2,3] && {!_checking}};
    case "start": {!_checking && {(STB_Visr_currentOrder find player) in [0,4]}};
    default {_checking && {serverTime < (STB_Visr_check select 1)} && {player in (STB_Visr_check select 3)}};
};
if (!_execute || !_allowed) exitWith {_allowed};
// Optional command integration covers both ACE and keybound ready-check replies.
if (_action in ["start","ready","wait","unable"] && {
    call (missionNamespace getVariable ["STB_Visr_commandBlocked",{false}])
}) exitWith {false};
switch (_action) do {
    case "names": {
        STB_Visr_ammoUntil = 0;
        call STB_Visr_fnc_showRoster;
    };
    case "ammo";
    case "detail": {
        if ((_display getVariable ["STB_Visr_namesUntil",0]) > 0) then {call STB_Visr_fnc_showRoster};
        STB_Visr_detail = _action == "detail";
        STB_Visr_ammoUntil = diag_tickTime + 6;
        STB_Visr_nextQuery = 0;
        call STB_Visr_fnc_sync;
    };
    case "start": {["STB_Visr_request",[player,-1,0]] call CBA_fnc_serverEvent};
    default {
        private _answer = ["","ready","wait","unable"] find _action;
        ["STB_Visr_request",[player,STB_Visr_check select 0,_answer]] call CBA_fnc_serverEvent;
    };
};
true
