call STB_Visr_fnc_network;
call STB_Visr_fnc_checks;
if (!hasInterface) exitWith {};
STB_Visr_nextQuery = 0;
STB_Visr_ammoUntil = 0;
STB_Visr_detail = false;
STB_Visr_currentOrder = [];
call STB_Visr_fnc_bind;
STB_Visr_started = -1;
STB_Visr_layer = "STB_VisrPreview" call BIS_fnc_rscLayer;

// TCP fires its event before the equipment checks and the active flag update.
["TCP_visrToggle", {
    [STB_Visr_fnc_sync, []] call CBA_fnc_execNextFrame;
}] call CBA_fnc_addEventHandler;
// Also catch an already enabled visor, respawn, video changes and settings edits.
[STB_Visr_fnc_sync, 0.25] call CBA_fnc_addPerFrameHandler;
["62nd STB - VISR","STB_Visr_replay","Replay simulated ready check",
    {call STB_Visr_fnc_pulse; false}, "", [0,[false,false,false]], false
] call CBA_fnc_addKeybind;


if (!isNil "ace_interact_menu_fnc_createAction") then {
    private _action = ["STB_Visr_replay","VISR - Test ready check","",
        {call STB_Visr_fnc_pulse},
        {STB_Visr_mode == 6 && {STB_Visr_role > 0} && {player getVariable ["TCP_VISR_ACTIVE",false]}}
    ] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,["ACE_SelfActions"],_action,true] call ace_interact_menu_fnc_addActionToClass;
};
