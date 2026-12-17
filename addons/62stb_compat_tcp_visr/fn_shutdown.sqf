// A separate title can never delay TCP's own off toggle or consume the next keypress.
disableSerialization;
params [["_class",""]];
private _layer = "STB_VisrShutdown" call BIS_fnc_rscLayer;
if (STB_Visr_shutdownHandler >= 0) then {
    [STB_Visr_shutdownHandler] call CBA_fnc_removePerFrameHandler;
    STB_Visr_shutdownHandler = -1;
    _layer cutText ["","PLAIN",0];
};
if (_class == "" || {!isClass (configFile >> "RscTitles" >> _class)}) exitWith {};
_layer cutRsc ["STB_VisrShutdown","PLAIN",0,false];
private _display = uiNamespace getVariable ["STB_Visr_shutdownDisplay",displayNull];
if (isNull _display) exitWith {};
[_display,_class,true] call STB_Visr_fnc_rimLayout;
[_display,0,true] call STB_Visr_fnc_rimFrame;
[true] call STB_Visr_fnc_powerTone;
STB_Visr_shutdownHandler = [{
    disableSerialization;
    params ["_args","_handle"];
    if (_handle != STB_Visr_shutdownHandler) exitWith {};
    _args params ["_unit","_start"];
    private _display = uiNamespace getVariable ["STB_Visr_shutdownDisplay",displayNull];
    private _p = (diag_tickTime-_start)/0.25;
    if (_p >= 1 || {isNull _display} || {visibleMap} || {!alive _unit} || {_unit != player}
        || {!STB_Visr_shutdownEnabled}) exitWith {[] call STB_Visr_fnc_shutdown};
    [_display,_p,true] call STB_Visr_fnc_rimFrame;
},0,[player,diag_tickTime]] call CBA_fnc_addPerFrameHandler;
