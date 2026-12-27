/* Each machine reads only its own inventories, including locally owned AI.
   The request is sent only to the group. Reply only to the requesting player. */
["STB_Visr_query",{
    params ["_observer","_targets"];
    if (isNull _observer || {!alive _observer} || {!isPlayer _observer}) exitWith {};
    private _group = group _observer;
    private _local = _targets select {local _x && {alive _x} && {group _x == _group}};
    // Keep reporting locally owned AI even when the host's own helmet is jammed.
    if (hasInterface && {missionNamespace getVariable ["STB_Visr_offline",false]}) then {
        _local = _local - [player];
    };
    private _order = [];
    if (local (leader _group)) then {_order = [_group] call STB_Visr_fnc_roster};
    if (_local isNotEqualTo []) then {
        ["STB_Visr_reply",[_group,_order,_local apply {[_x] call STB_Visr_fnc_sample}],_observer] call CBA_fnc_targetEvent;
    };
}] call CBA_fnc_addEventHandler;

if (!hasInterface) exitWith {};
["STB_Visr_reply",{
    params ["_group","_order","_reports"];
    if (STB_Visr_offline || {isNull player} || {group player != _group}) exitWith {};
    if (count _order == 8 && {(_order findIf {!isNull _x && {group _x != _group}}) < 0}) then {
        _group setVariable ["STB_Visr_shared",[diag_tickTime,_order]];
    };
    {
        _x params ["_unit","_tag","_mags","_rounds"];
        if (!isNull _unit && {group _unit == _group}) then {
            _unit setVariable ["STB_Visr_sample",[_group,diag_tickTime,_tag,_mags,_rounds]];
        };
    } forEach _reports;
}] call CBA_fnc_addEventHandler;
