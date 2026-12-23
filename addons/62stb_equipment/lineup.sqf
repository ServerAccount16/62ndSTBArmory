// Run locally in an Eden single-player preview. Repeat to move the model.
// Pass [true] to clear the model, including any previous comparison lineup.
if (!hasInterface || {isMultiplayer} || {isNull player}) exitWith {};
{
    if (!isNull _x) then {deleteVehicle _x};
} forEach (missionNamespace getVariable ["STB_WL_models",[]]);
STB_WL_models = [];
if (_this isEqualTo [true]) exitWith {};

// Woodland keeps its original suffix so saved loadouts continue to work.
private _name = _this param [0, "Woodland", [""]];
private _suffix = ["Woodland08", _name] select (_name != "Woodland");
private _items = configFile >> "CfgWeapons";
private _suit = "STB_U_" + _suffix;
private _vest = "STB_V_M43D_ODST_4_" + _suffix;
private _helmet = "STB_H_ECH55D_" + _suffix + "_Blue";
if ([_suit,_vest,_helmet] findIf {!isClass (_items >> _x)} >= 0) exitWith {
    hint "Check the finish name and load the current 62nd Armory build with TCP.";
};

private _pos = player modelToWorld [0,6,0];
_pos set [2,0];
private _group = createGroup [west,true];
private _unit = _group createUnit ["B_Soldier_F",_pos,[],0,"CAN_COLLIDE"];
_unit allowDamage false;
_unit disableAI "ALL";
_unit setUnitPos "UP";
_unit setDir (getDir player + 180);
_unit setPosATL _pos;
_unit setUnitLoadout [[],[],[],[_suit,[]],[_vest,[]],[],_helmet,"",[],["","","","","",""]];
STB_WL_models pushBack _unit;
systemChat _name;
