/* FF_62ND random gear: soldiers already in the mission, then every soldier created later (Eden, Zeus, scripts, respawn). */
if (!isNil "FF_62ND_randomInit") exitWith {};
FF_62ND_randomInit = true;
// multiplayer: the server spawns the AI with its copy of this mod; a player whose copy is another export is told
private _ffSt = getText (configFile >> "CfgPatches" >> "ff_62nd_faction" >> "ffExport");
if (isMultiplayer && {isServer}) then {missionNamespace setVariable ["FF_62ND_exportSrv", _ffSt, true]};
if (isMultiplayer && {hasInterface} && {!isServer}) then {
    _ffSt spawn {
        private _t = diag_tickTime + 90;
        waitUntil {uiSleep 1; !isNil "FF_62ND_exportSrv" || {diag_tickTime > _t}};
        if (!isNil "FF_62ND_exportSrv" && {FF_62ND_exportSrv != _this}) then {
            systemChat format ["FF_62ND: the server runs another export of this faction (server: %1, yours: %2). Soldiers spawn with the server's gear - give the server the same mod.", FF_62ND_exportSrv, _this];
        };
    };
};
{[_x] call FF_62ND_fnc_loadoutUnit; [_x] call FF_62ND_fnc_randomUnit; [_x] call FF_62ND_fnc_identityUnit} forEach allUnits;
{[_x] call FF_62ND_fnc_pylonUnit} forEach vehicles;
addMissionEventHandler ["EntityCreated", {
    params ["_e"];
    if (_e isKindOf "CAManBase" && {isArray (configOf _e >> "FF_loadout") || {isArray (configOf _e >> "FF_random")} || {isArray (configOf _e >> "FF_identity")} || {isText (configOf _e >> "FF_insignia")} || {isArray (configOf _e >> "FF_textures")}}) then {
        _e spawn {sleep 0.1; [_this] call FF_62ND_fnc_loadoutUnit; [_this] call FF_62ND_fnc_randomUnit; [_this] call FF_62ND_fnc_identityUnit};
    };
    if (isArray (configOf _e >> "FF_pylons")) then {
        _e spawn {sleep 0.1; [_this] call FF_62ND_fnc_pylonUnit};
    };
}];
