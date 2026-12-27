// Shared by the local menu and server. Server resolves its own roster.
params ["_caller",["_server",false]];
private _group = group _caller;
private _seats = [_group] call STB_Visr_fnc_roster;
private _shared = _group getVariable ["STB_Visr_shared",[-10,[]]];
if (!_server && {diag_tickTime - (_shared select 0) < 6} && {count (_shared select 1) == 8} &&
    {(_shared select 1) findIf {!isNull _x && {group _x != _group}} < 0}) then {
    _seats = _shared select 1;
};
private _living = _seats select {!isNull _x && {isPlayer _x} && {alive _x} && {group _x == _group}};
private _lead = objNull;
{
    private _unit = _seats select _x;
    if (_unit in _living && {lifeState _unit != "INCAPACITATED"} &&
        {!(_unit getVariable ["ACE_isUnconscious",false])}) exitWith {_lead = _unit};
} forEach [0,4,2,3,5,6,7,1];
private _level = 0;
if (_caller in _living && {lifeState _caller != "INCAPACITATED"} && {!(_caller getVariable ["ACE_isUnconscious",false])}) then {
    if (_caller == (_seats select 4)) then {_level = 1};
    if (_caller == _lead) then {_level = 2};
};
private _choices = [];
if (_level > 0) then {
    private _a = (_seats select [0,4]) arrayIntersect _living;
    private _b = (_seats select [4,4]) arrayIntersect _living;
    private _pool = [_b,_living] select (_level == 2);
    private _add = {
        params ["_id","_label","_people"];
        if (_people isNotEqualTo []) then {_choices pushBack [[_caller,_group,_id],_label,_people]};
    };
    if (_level == 2) then {
        ["squad","Squad",_living] call _add;
        ["alpha","Team A",_a] call _add;
    };
    ["bravo","Team B",_b] call _add;
    ["medic","Corpsmen",_pool select {
        _x getUnitTrait "Medic" || {(_x getVariable ["ace_medical_medicClass",0]) > 0} ||
        {_x == (_seats select 1) && {_x getVariable ["STB_Visr_slot",0] == 2}}
    }] call _add;
    ["rto","JTAC / RTO",_pool select {
        private _words = (toUpper (roleDescription _x)) splitString " @/()[]_-.,";
        _x getVariable ["STB_Link_rto",("JTAC" in _words || {"RTO" in _words})]
    }] call _add;
    {
        private _sample = _x getVariable ["STB_Visr_sample",[]];
        private _tag = if (!_server && {_x == _caller}) then {STB_Visr_callsign} else {_sample param [2,""]};
        _tag = [_x,_tag] call STB_Visr_fnc_tag;
        [_x,format ["0%1 %2",(_seats find _x) + 1,_tag],[_x]] call _add;
    } forEach _pool;
};
[_level,_choices,_lead == (_seats select 0)]
