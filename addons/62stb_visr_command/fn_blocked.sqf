// Check when committing the action, never when ACE merely enumerates the menu.
params [["_positional",false]];
(call STB_Link_fnc_faults) params ["_targeting","","_comms","_critical"];
if (!_comms && {!(_positional && {_targeting})}) exitWith {false};
private _message = if (_critical) then {"COMMAND SYSTEM OFFLINE"} else {
    ["TARGETING OFFLINE","TACTICAL LINK OFFLINE"] select _comms
};
STB_Link_notice = [_message,serverTime + 1.5,[0,2] select _comms];
call STB_Link_wake;
true
