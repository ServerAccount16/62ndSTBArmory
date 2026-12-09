/* FF_62ND random gear in the Eden editor: a soldier placed in the editor shows a random pick straight away, and so do the
   soldiers of a mission that is opened (each still in his class default). */
private _disp = findDisplay 313;
if (isNull _disp) exitWith {};
if !(_disp getVariable ["FF_62ND_randomEH", false]) then {
    _disp setVariable ["FF_62ND_randomEH", true];
    // after every editor action (placing, pasting, undo...) look for soldiers that have no pick yet; the editor sets a
    // new soldier up after the action, so look a moment later. Copies and edited loadouts are not class defaults: kept
    add3DENEventHandler ["OnHistoryChange", {[] spawn {uiSleep 0.1; call FF_62ND_fnc_randomEden}}];
};
{
    if (_x isKindOf "CAManBase" && {isNil {_x getVariable "FF_loadoutDone"}}) then {[_x] call FF_62ND_fnc_loadoutUnit};
    if (_x isKindOf "CAManBase" && {isNil {_x getVariable "FF_randomDone"}} && {isArray (configOf _x >> "FF_random")}) then {[_x] call FF_62ND_fnc_randomUnit};
    if (_x isKindOf "CAManBase" && {isNil {_x getVariable "FF_identityDone"}}) then {[_x] call FF_62ND_fnc_identityUnit};
    if (isNil {_x getVariable "FF_pylonsDone"} && {isArray (configOf _x >> "FF_pylons")}) then {[_x] call FF_62ND_fnc_pylonUnit};
} forEach (all3DENEntities # 0);
