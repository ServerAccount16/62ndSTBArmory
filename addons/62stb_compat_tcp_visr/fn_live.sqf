/* Returns effective view and fixed seats. */
private _group = group player;
private _members = units _group;
private _now = diag_tickTime;
private _order = [_group] call STB_Visr_fnc_roster;
private _shared = _group getVariable ["STB_Visr_shared",[-10,[]]];
if (_now - (_shared select 0) < 6 && {((_shared select 1) findIf {!isNull _x && {!(_x in _members)}}) < 0}) then {
    _order = _shared select 1;
};
STB_Visr_currentOrder = _order;
private _acting = !isNil "STB_Visr_orderView" && {call STB_Visr_orderView};
private _role = STB_Visr_mode;
if !(_role in [1,2,3]) then {
    _role = switch (true) do {
        case (_acting): {1};
        case (player == (_order select 0)): {1};
        case (player == (_order select 4)): {2};
        case (player == (_order select 1) && {player getUnitTrait "Medic" || {(player getVariable ["ace_medical_medicClass",0]) > 0} || {player getVariable ["STB_Visr_slot",0] == 2}}): {3};
        default {0};
    };
};
if (STB_Visr_check isNotEqualTo []) then {
    // An automatic rifleman gets only the temporary center prompt.
    if (_role == 0) then {_role = 4};
};
private _signature = [player,_group,leader _group,_members,STB_Visr_mode,_role];
private _changed = _signature isNotEqualTo (missionNamespace getVariable ["STB_Visr_lastGroup",[]]);
if (_changed ||
    {_role in [1,2,3] && {_now >= STB_Visr_nextQuery}}) then {
    // Keep names available after death, even for wearers without roster rows.
    if (_changed) then {
        STB_Visr_memberNames = _members apply {name _x};
    };
    STB_Visr_lastGroup = _signature;
    STB_Visr_nextQuery = _now + 2;
    private _targets = _order select {!isNull _x};
    if (!isNull (leader _group)) then {_targets pushBackUnique (leader _group)};
    ["STB_Visr_query",[player,_targets],_targets] call CBA_fnc_targetEvent;
};
if (_role in [0,4]) exitWith {[_role,[]]};
private _readout = STB_Visr_readout;
if (_readout == 0) then {_readout = [1,4] select (_role == 3)};
private _rows = [];
private _used = [];
{
    private _unit = _x;
    private _row = ["","",false,"",""];
    if (!isNull _unit && {_unit in _members}) then {
        private _report = _unit getVariable ["STB_Visr_sample",[grpNull,-10,"",-1,0]];
        _report params ["_from","_time","_tag","_mags","_rounds"];
        private _fresh = _from == _group && {_now - _time < 6} && {alive _unit};
        if (_from != _group || {_tag == ""}) then {_tag = [_unit] call STB_Visr_fnc_tag};
        if (_tag == "") then {_tag = format ["S0%1",_forEachIndex+1]};
        private _base = _tag select [0,3];
        private _suffix = 1;
        while {_tag in _used} do {
            _suffix = _suffix + 1;
            _tag = _base + str _suffix;
        };
        _used pushBack _tag;
        private _spares = "-";
        private _detail = "-";
        if (_fresh && {_mags >= 0}) then {
            _spares = str _mags;
            _detail = format ["%1 / %2",_mags,_rounds];
        };
        private _value = switch (_readout) do {
            case 1: {format ["0%1",_forEachIndex+1]};
            case 2: {_spares};
            case 3: {_detail};
            case 4: {
                private _pulse = _unit getVariable ["ace_medical_heartRate",-1];
                if (_fresh && {_pulse >= 0}) then {str round _pulse} else {"-"}
            };
            default {""};
        };
        _row = [_tag,_value,_fresh && {_unit getVariable ["ACE_isUnconscious",false]},name _unit,[_spares,_detail] select STB_Visr_detail];
    };
    _rows pushBack _row;
} forEach _order;
[_role,_rows]
