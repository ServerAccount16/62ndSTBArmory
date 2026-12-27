if (!hasInterface) exitWith {};
STB_Link_setROE = {
    params ["_code","_name"];
    private _squad = [[player,group player,"squad"],"Squad",units group player];
    private _id = ["roe",[_code,_name],_squad] call STB_Link_fnc_send;
    [player,_code,_name,_id] call STB_Link_fnc_roe;
};
STB_Link_scan = [];
STB_Link_serial = 0;
STB_Link_lastRequest = createHashMap;
STB_Link_notice = [];
STB_Visr_commandBlocked = {[] call STB_Link_fnc_blocked};
STB_Visr_linkDown = {(call STB_Link_fnc_faults) select 2};
STB_Link_active = {
    alive player && {player getVariable ["TCP_VISR_ACTIVE",false]} &&
    {!(player getVariable ["ACE_isUnconscious",false])} && {lifeState player != "INCAPACITATED"}
};

// Only answer a live squadmate. No inventory broadcast or persistent JIP state.
["STB_Link_request", {
    params ["_caller","_serial"];
    if (!isPlayer _caller || {!alive _caller} || {_caller == player} || {group _caller != group player}) exitWith {};
    private _key = netId _caller;
    if (diag_tickTime < (STB_Link_lastRequest getOrDefault [_key,-1])) exitWith {};
    STB_Link_lastRequest set [_key,diag_tickTime + 1];
    private _active = call STB_Link_active;
    private _radio = if (_active) then {[true] call STB_Link_fnc_radio} else {["","VISR OFF"]};
    if (_active && {call STB_Visr_linkDown}) then {
        _active = false;
        _radio = ["","VISR FAULT"];
    };
    ["STB_Link_reply",[_serial,player,_active,_radio,[player,STB_Visr_callsign] call STB_Visr_fnc_tag],_caller] call CBA_fnc_targetEvent;
}] call CBA_fnc_addEventHandler;

["STB_Link_reply", {
    params ["_serial","_unit","_active","_radio","_tag"];
    if (STB_Link_scan isEqualTo [] || {_serial != STB_Link_serial} || {group _unit != group player}) exitWith {};
    private _rows = STB_Link_scan select 3;
    private _index = _rows findIf {(_x select 0) == _unit};
    if (_index < 0) exitWith {};
    private _row = _rows select _index;
    if ((_row select 1) isNotEqualTo [] || {(_row select 2) != ""}) exitWith {};
    _row set [1,[_active,_radio,[_unit,_tag] call STB_Visr_fnc_tag]];
}] call CBA_fnc_addEventHandler;

[{
    private _item = ["STB_Link_scan","888S network diagnostics","",{
        call STB_Link_fnc_scan
    },{
        call STB_Link_active && {STB_Link_scan isEqualTo []}
    }] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,["ACE_SelfActions","STB_Visr"],_item,true] call ace_interact_menu_fnc_addActionToClass;
    call STB_Link_fnc_orders;
},[]] call CBA_fnc_execNextFrame;
