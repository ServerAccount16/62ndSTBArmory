/* FF_62ND random gear (Faction Forge): when a soldier of this faction spawns, each slot with a pool (FF_random[] in his
   class) gets a random pick. A loadout already changed by the mission (Eden, scripts) is left alone, and so is a unit with
   this setVariable ["FF_noRandom", true]  in its init. */
params ["_u"];
if (!local _u || {!alive _u} || {_u getVariable ["FF_randomDone", false]} || {_u getVariable ["FF_noRandom", false]}) exitWith {};
private _pools = getArray (configOf _u >> "FF_random");
if (_pools isEqualTo []) exitWith {};
_u setVariable ["FF_randomDone", true];
private _lo = getUnitLoadout _u;
private _def = _u getVariable ["FF_defLoadout", getUnitLoadout (typeOf _u)];
private _key = {
    params ["_l", "_s"];
    switch (_s) do {
        case "primary": {(_l # 0) param [0, ""]};
        case "secondary": {(_l # 1) param [0, ""]};
        case "handgun": {(_l # 2) param [0, ""]};
        case "uniform": {(_l # 3) param [0, ""]};
        case "vest": {(_l # 4) param [0, ""]};
        case "backpack": {(_l # 5) param [0, ""]};
        case "headgear": {_l # 6};
        case "facewear": {_l # 7};
        case "nvg": {(_l # 9) param [5, ""]};
        default {""};
    }
};
// (facewear does not count: the game's identities hand out glasses at random)
if ((_pools findIf {(_x # 0) != "facewear" && {([_lo, _x # 0] call _key) != ([_def, _x # 0] call _key)}}) >= 0) exitWith {};
private _tx = [];
_u setUnitLoadout ([_lo, _pools, createHashMap, _tx] call FF_62ND_fnc_randomApply);
// a uniform picked with painted-on camo (ACE Arsenal Extended): its textures, and the class's own uniform textures stay off
if (_tx isNotEqualTo []) then {_u setVariable ["FF_randomTex", true, true]; {if (is3DEN) then {_u setObjectTexture _x} else {_u setObjectTextureGlobal _x}} forEach _tx};
