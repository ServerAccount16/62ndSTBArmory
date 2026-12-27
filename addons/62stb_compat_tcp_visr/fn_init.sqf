call STB_Visr_fnc_network;
call STB_Visr_fnc_damageInit;
call STB_Visr_fnc_checks;
if (!hasInterface) exitWith {};
STB_Visr_systemLayer = "STB_VisrSystems" call BIS_fnc_rscLayer;
STB_Visr_systemGear = [];
STB_Visr_rebootEnd = 0;
STB_Visr_diagEnd = 0;
STB_Visr_manual = false;
STB_Visr_auto = false;
STB_Visr_offline = false;
STB_Visr_systemAvailable = {
    STB_Visr_mode != 0 && {alive player} && {player getVariable ["TCP_VISR_ACTIVE",false]} &&
    {!(player getVariable ["ACE_isUnconscious",false])} && {lifeState player != "INCAPACITATED"}
};
STB_Visr_nextQuery = 0;
STB_Visr_ammoUntil = 0;
STB_Visr_detail = false;
STB_Visr_currentOrder = [];
STB_Visr_flatlineLayer = "STB_VisrFlatline" call BIS_fnc_rscLayer;
STB_Visr_flatlineState = [];
addMissionEventHandler ["EntityKilled",STB_Visr_fnc_flatline];
call STB_Visr_fnc_bind;
STB_Visr_layer = "STB_VisrPreview" call BIS_fnc_rscLayer;
STB_Visr_bootLayer = "STB_VisrBoot" call BIS_fnc_rscLayer;
STB_Visr_bootHandler = -1;
STB_Visr_handoff = false;
STB_Visr_bootedGear = [];
STB_Visr_wasActive = false;
STB_Visr_wearer = objNull;
call STB_Visr_fnc_trackHelmet;
STB_Visr_shutdownHandler = -1;
// Reuse TCP's action ID. CBA replaces the handler for each existing binding
// and keeps the player's saved keys. Scripted TCP activations remain immediate.
private _toggle = ["The Cole Protocol","TCP_VISR_TOGGLE_KEY"] call CBA_fnc_getKeybind;
if (!isNil "_toggle") then {
    _toggle params ["_addon","_id","_title","_down","_up","","_hold","_delay"];
    STB_Visr_tcpToggle = _down;
    // Consume the key only when VISR handled it, to avoid a second vanilla action.
    [_addon,_id,[_title,"Toggles VISR"],{[] call STB_Visr_fnc_boot},_up,
        [15,[false,false,false]],_hold,_delay,false] call CBA_fnc_addKeybind;
};

// TCP fires its event before the equipment checks and the active flag update.
["TCP_visrToggle", {
    if ((_this select 0) && {STB_Visr_shutdownHandler >= 0}) then {[] call STB_Visr_fnc_shutdown};
    // Keep the outgoing sweep alive over TCP's own activation.
    if (!(_this select 0) || {!STB_Visr_handoff}) then {call STB_Visr_fnc_stopBoot};
    if !(_this select 0) then {
        STB_Visr_rebootEnd = 0;
        STB_Visr_diagEnd = 0;
        call STB_Visr_fnc_damageStop;
        STB_Visr_wasActive = false;
    };
    [STB_Visr_fnc_sync, []] call CBA_fnc_execNextFrame;
}] call CBA_fnc_addEventHandler;
// Also catch an already enabled visor, respawn, video changes and settings edits.
[STB_Visr_fnc_sync, 0.25] call CBA_fnc_addPerFrameHandler;
if (isClass (configFile >> "CfgPatches" >> "tre_sys_core")) then {
    [STB_Visr_fnc_radio,0.05] call CBA_fnc_addPerFrameHandler;
};
