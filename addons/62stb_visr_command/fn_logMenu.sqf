private _open = STB_Link_logUntil > diag_tickTime;
private _view = ["STB_Link_historyView",["Show last orders","Hide log"] select _open,"",{
    if (STB_Link_logUntil > diag_tickTime) exitWith {STB_Link_logUntil = -1};
    if (!(call STB_Link_active) || {STB_Visr_mode == 0} || {call STB_Link_history isEqualTo []}) exitWith {};
    STB_Link_logUntil = diag_tickTime + 8;
    if (STB_Link_logHandle < 0) then {
        STB_Link_logHandle = [STB_Link_fnc_logHUD,0.05,[player,group player]] call CBA_fnc_addPerFrameHandler;
    };
},{true}] call ace_interact_menu_fnc_createAction;
private _children = [[_view,[],player]];
private _index = call STB_Link_orderIndex;
if (_index >= 0) then {
    private _mark = STB_Link_marks select _index;
    private _recall = ["STB_Link_recall","Recall " + ((_mark select 0) select 0),"",{
        private _index = call STB_Link_orderIndex;
        if (_index < 0 || {!(call STB_Link_active)} || {STB_Visr_mode == 0}) exitWith {};
        (STB_Link_marks select _index) params ["","","","_owner","_helmet","_goggles","_receipt","","","_target"];
        if ((_this select 2) != (_receipt select 0) || {_owner != player} || {group player != ((_target select 0) select 1)} ||
            {headgear player != _helmet} || {goggles player != _goggles}) exitWith {};
        if ([] call STB_Link_fnc_blocked) exitWith {};
        // Replay the original order cue without touching the answer or expiry.
        _receipt set [3,serverTime + 3];
        _receipt set [7,true];
        STB_Link_logUntil = -1;
    },{true},{},(_mark select 6) select 0] call ace_interact_menu_fnc_createAction;
    _children pushBack [_recall,[],player];
};
_children
