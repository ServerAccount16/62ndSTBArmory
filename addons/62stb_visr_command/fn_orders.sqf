STB_Link_marks = [];
STB_Link_tx = 0;
STB_Link_logUntil = -1;
STB_Link_logHandle = -1;
STB_Link_logArea = [];
STB_Link_history = {
    private _log = player getVariable ["STB_Link_history",[]];
    if (_log isEqualTo [] || {(_log select 0) != group player}) exitWith {[]};
    _log select 1
};
STB_Link_badges = [];
STB_Visr_orderView = STB_Link_fnc_orderView;
STB_Visr_orderOverlay = STB_Link_fnc_orderOverlay;
STB_Link_markerHandle = -1;
STB_Link_specs = [];
STB_Link_authorityKey = [];
STB_Link_selection = [];
STB_Link_canCommand = {((call STB_Link_fnc_authority) select 0) > 0};
STB_Link_plan = [];
STB_Link_stage = 0;
STB_Link_revision = 0;
STB_Link_planOwner = [];
STB_Link_watchMarks = {
    if (STB_Link_markerHandle < 0) then {
        STB_Link_markerHandle = [STB_Link_fnc_markers,0,[]] call CBA_fnc_addPerFrameHandler;
    };
};
STB_Link_resetPlan = {
    STB_Link_plan = [];
    STB_Link_planOwner = [];
    STB_Link_stage = 0;
    STB_Link_revision = STB_Link_revision + 1;
};
STB_Link_atPoint = {
    params ["_point"];
    private _feet = getPosASL player;
    isNull objectParent player && {_feet distance2D _point <= 5} && {abs ((_feet select 2) - (_point select 2)) <= 2}
};
// Read the live Arma profile with TCP's VISR text and error defaults.
STB_Link_textColor = {
    [
        profileNamespace getVariable ["IGUI_TEXT_RGB_R",0.87],
        profileNamespace getVariable ["IGUI_TEXT_RGB_G",1],
        profileNamespace getVariable ["IGUI_TEXT_RGB_B",1],
        profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]
    ]
};
STB_Link_errorColor = {
    [
        profileNamespace getVariable ["IGUI_ERROR_RGB_R",0.8],
        profileNamespace getVariable ["IGUI_ERROR_RGB_G",0],
        profileNamespace getVariable ["IGUI_ERROR_RGB_B",0],
        profileNamespace getVariable ["IGUI_ERROR_RGB_A",0.4]
    ]
};
STB_Link_canDesignate = {
    call STB_Link_active && {STB_Visr_mode != 0} && {isNull objectParent player} &&
    {cameraOn == player} && {!visibleMap} && {STB_Link_scan isEqualTo []} &&
    {!isNil "ace_common_fnc_addActionEventHandler"} && {!isNil "ace_common_fnc_removeActionEventHandler"}
};
private _branch = {
    params ["_id","_title","_slots","_clearText"];
    private _hasMarks = {
        private _slots = _this select 2;
        STB_Link_marks findIf {((_x select 0) select 3) in _slots} >= 0
    };
    private _menu = [_id,_title,"",{},{
        if ("order" in (_this select 2) && {!(call STB_Link_canCommand)}) exitWith {
            STB_Link_plan isNotEqualTo [] || {call STB_Link_orderIndex >= 0} || {call STB_Link_running}
        };
        call STB_Link_canDesignate || {STB_Link_marks isNotEqualTo []}
    },{},_slots] call ace_interact_menu_fnc_createAction;
    private _path = ["CAManBase",1,["ACE_SelfActions","STB_Visr"],_menu,true] call ace_interact_menu_fnc_addActionToClass;
    private _clear = [_id + "_clear",_clearText,"",{
        if !([] call STB_Link_fnc_blocked) then {
            private _slots = _this select 2;
            if ("order" in _slots && {STB_Link_stage > 0}) then {call STB_Link_resetPlan};
            if !("order" in _slots) then {["clearSignals",[]] call STB_Link_fnc_send};
            [_slots] call STB_Link_fnc_clear;
        };
    },_hasMarks,{},_slots] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,_path,_clear,true] call ace_interact_menu_fnc_addActionToClass;
    _path
};
private _command = ["STB_Link_command","Command",["order"],"Clear order"] call _branch;
[_command] call STB_Link_fnc_commandMenu;
private _threats = ["infantry","vehicle","air","explosives"];
private _support = ["lz","ccp","support"];
private _slots = ["contact","danger","clear","request","cue"] + _threats + _support;
private _signals = ["STB_Link_signals","Tactical Signals",_slots,"Clear signals"] call _branch;
private _category = {
    params ["_id","_name"];
    private _item = [_id,_name,"",{},STB_Link_canDesignate] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,_signals,_item,true] call ace_interact_menu_fnc_addActionToClass
};
private _threatPath = ["STB_Link_threats","Threats"] call _category;
private _supportPath = ["STB_Link_support","Support"] call _category;
{
    _x params ["_name","_seconds","_slot",["_onMe",false]];
    private _id = (_name splitString " ") joinString "";
    private _icon = format ["\z\62stb\addons\62stb_visr_command\ui\%1.paa",toLower _id];
    private _path = [_signals,_command] select (_slot == "order");
    if (_slot in _threats) then {_path = _threatPath};
    if (_slot in _support) then {_path = _supportPath};
    if (_slot == "order") then {STB_Link_specs pushBack [_name,_seconds,_icon,_slot,_onMe]};
    private _action = ["STB_Link_" + _id,_name,_icon,{
        // Let ACE release its interaction key and cursor before taking focus.
        [STB_Link_fnc_designate,_this select 2] call CBA_fnc_execNextFrame;
    },{call STB_Link_canDesignate && {((_this select 2) select 3) != "order" || {call STB_Link_canCommand}}},{},[_name,_seconds,_icon,_slot,_onMe],[0,0,0],2,[false,false,false,false,false],{
        params ["","","_order","_action"];
        _action set [2,[_order select 2,(call STB_Link_textColor) call BIS_fnc_colorRGBAtoHTML]];
    }] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,_path,_action,true] call ace_interact_menu_fnc_addActionToClass;
} forEach (call STB_Link_fnc_catalog);
