/* Mission pins win. Keep surviving members in their previous seats whenever possible.
   No changes to group leadership, rank, assigned team or loadouts. */
params ["_group"];
private _members = units _group;
private _pins = _members apply {_x getVariable ["STB_Visr_slot",0]};
private _medics = _members select {_x getUnitTrait "Medic" || {(_x getVariable ["ace_medical_medicClass",0]) > 0}};
private _key = [leader _group,_members,_pins,_medics];
if (_key isEqualTo (_group getVariable ["STB_Visr_orderKey",[]])) exitWith {
    _group getVariable "STB_Visr_order"
};
private _old = _group getVariable ["STB_Visr_order",[]];
private _slots = [objNull,objNull,objNull,objNull,objNull,objNull,objNull,objNull];
private _free = +_members;
private _place = {
    params ["_index","_unit"];
    if (_unit in _free && {isNull (_slots select _index)}) then {
        _slots set [_index,_unit];
        _free deleteAt (_free find _unit);
    };
};
{
    if (_x in [1,2,3,4,5,6,7,8]) then {[_x-1,_members select _forEachIndex] call _place};
} forEach _pins;
[0,leader _group] call _place;
{[1,_x] call _place} forEach _medics;
{
    if (_x isKindOf "TCP_B_UNSC_MC_ODST_Soldier_TL" || {"teamleader" in (toLower (getText (configOf _x >> "icon")))}) then {
        [4,_x] call _place;
    };
} forEach _members;
// Preserve the old order before filling holes. Seat 5 doubles as acting assistant in an unmarked squad.
{[_forEachIndex,_x] call _place} forEach _old;
{
    if (_free isNotEqualTo []) then {[_x,_free select 0] call _place};
} forEach [0,1,2,3,4,5,6,7];
_group setVariable ["STB_Visr_orderKey",_key];
_group setVariable ["STB_Visr_order",_slots];
_slots
