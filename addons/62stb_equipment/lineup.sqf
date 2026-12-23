// Run locally in an Eden single-player preview. Use ["Roles"] for all three or ["Enlisted"] for one.
// Pass [true] to clear the model, including any previous comparison lineup.
if (!hasInterface || {isMultiplayer} || {isNull player}) exitWith {};
{
    if (!isNull _x) then {deleteVehicle _x};
} forEach (missionNamespace getVariable ["STB_WL_models",[]]);
STB_WL_models = [];
if (_this isEqualTo [true]) exitWith {};

// Woodland keeps its original suffix so saved loadouts continue to work.
private _name = _this param [0, "Woodland", [""]];
private _roles = ["Crimson", "Corpsman", "Enlisted1"];
private _suffix = (_name splitString " ") joinString "";
// Preserve the original Crimson and Enlisted 1 loadout IDs.
if (_suffix == "Enlisted") then {_suffix = "Enlisted1"};
if (_suffix == "NCO") then {_suffix = "Crimson"};
if (_suffix == "Woodland") then {_suffix = "Woodland08"};
private _finishes = [[_suffix], _roles] select (_suffix == "Roles");
private _items = configFile >> "CfgWeapons";
private _kits = _finishes apply {
    private _suit = if (_x in _roles) then {
        "TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black"
    } else {
        "STB_U_" + _x
    };
    [_suit, "STB_V_M43D_ODST_4_" + _x, "STB_H_ECH55D_" + _x + "_Blue"]
};
if (_kits findIf {(_x findIf {!isClass (_items >> _x)}) >= 0} >= 0) exitWith {
    hint "Check the finish name and load the current 62nd Armory build with TCP.";
};

private _group = createGroup [west,true];
{
    _x params ["_suit", "_vest", "_helmet"];
    private _offset = (_forEachIndex - ((count _kits - 1) / 2)) * 1.8;
    private _pos = player modelToWorld [_offset,6,0];
    _pos set [2,0];
    private _unit = _group createUnit ["B_Soldier_F",_pos,[],0,"CAN_COLLIDE"];
    _unit allowDamage false;
    _unit disableAI "ALL";
    _unit setUnitPos "UP";
    _unit setDir (getDir player + 180);
    _unit setPosATL _pos;
    _unit setUnitLoadout [[],[],[],[_suit,[]],[_vest,[]],[],_helmet,"",[],["","","","","",""]];
    STB_WL_models pushBack _unit;
} forEach _kits;
systemChat ([_name, "NCO / Corpsman / Enlisted"] select (_suffix == "Roles"));
