/* FF_62ND pylons (Faction Forge): a vehicle of this faction spawns with the pylon loadout of its class (FF_pylons[]). A
   loadout already changed by the mission (Eden's pylon editor, scripts) is left alone. */
params ["_v"];
if (!local _v || {!alive _v} || {_v getVariable ["FF_pylonsDone", false]}) exitWith {};
private _want = getArray (configOf _v >> "FF_pylons");
if (_want isEqualTo []) exitWith {};
_v setVariable ["FF_pylonsDone", true];
private _def = (configProperties [configOf _v >> "Components" >> "TransportPylonsComponent" >> "pylons", "isClass _x"]) apply {toLower getText (_x >> "attachment")};
if (((getPylonMagazines _v) apply {toLower _x}) isNotEqualTo _def) exitWith {};
[_v, _want] call FF_62ND_fnc_pylonApply;
