// All ACE actions refer to the exact draft or active stage that was shown.
params ["_op","_revision",["_data",[]]];
if (_revision != STB_Link_revision || {!(call STB_Link_canDesignate)}) exitWith {};
private _owner = [player,headgear player,goggles player,group player];
private _count = count STB_Link_plan;
if (_count > 0 && {STB_Link_planOwner isNotEqualTo _owner}) exitWith {};
if ([] call STB_Link_fnc_blocked) exitWith {};
private _notify = {
    STB_Link_notice = [_this,serverTime + 2,-1];
    call STB_Link_wake;
};
if (_op == "cancel") exitWith {
    private _running = STB_Link_stage > 0;
    call STB_Link_resetPlan;
    private _slots = [[],["order"]] select _running;
    [_slots] call STB_Link_fnc_clear;
    (["DRAFT DISCARDED","SEQUENCE CANCELLED"] select _running) call _notify;
};
if !(call STB_Link_canCommand) exitWith {};
if (_op == "retarget") exitWith {
    private _index = _data select 0;
    if (_index < STB_Link_stage || {_index >= _count}) exitWith {};
    private _target = [_data select 1,true] call STB_Link_fnc_audience;
    if (_target isEqualTo []) exitWith {};
    private _entry = STB_Link_plan select _index;
    _entry set [4,_target select 0];
    _entry set [5,_target select 1];
    STB_Link_revision = STB_Link_revision + 1;
    format ["STAGE %1   /   %2",_index + 1,toUpper (_target select 1)] call _notify;
};
if (_op == "advance") exitWith {
    if (_count == 0) exitWith {};
    if (call STB_Link_running) exitWith {"WAIT FOR COUNTDOWN OR ABORT" call _notify};
    if (STB_Link_stage < _count && {([(STB_Link_plan select STB_Link_stage) select 4,true] call STB_Link_fnc_audience) isEqualTo []}) exitWith {};
    // Retire the previous linked EXECUTE/ABORT caption before showing a new stage.
    if (STB_Link_timer isNotEqualTo [] && {(STB_Link_timer select 1) != ""}) then {STB_Link_timer = []};
    if (STB_Link_stage >= _count) exitWith {
        call STB_Link_resetPlan;
        [["order"],"COMPLETED"] call STB_Link_fnc_clear;
        "SEQUENCE COMPLETE" call _notify;
    };
    (STB_Link_plan select STB_Link_stage) params ["_spec","_point","_facing","_delay","_ref"];
    STB_Link_revision = STB_Link_revision + 1;
    STB_Link_stage = STB_Link_stage + 1;
    STB_Link_notice = [];
    [_spec,_point,_facing,true,_ref] call STB_Link_fnc_place;
    if (_delay > 0) then {[_delay,true] call STB_Link_fnc_countdown};
};
if (STB_Link_stage > 0) exitWith {};
if (_op == "designate") exitWith {
    if (_count < 8) then {
        [STB_Link_fnc_designate,_data + [_revision]] call CBA_fnc_execNextFrame;
    };
};
if (_op == "append") exitWith {
    if (_count >= 8) exitWith {};
    STB_Link_planOwner = _owner;
    STB_Link_plan pushBack _data;
    STB_Link_revision = STB_Link_revision + 1;
    call STB_Link_watchMarks;
    format ["STAGE %1 ADDED   /   %2",_count + 1,toUpper ((_data select 0) select 0)] call _notify;
};
_data params ["_index",["_value",0]];
if (_index < 0 || {_index >= _count}) exitWith {};
private _entry = STB_Link_plan select _index;
switch (_op) do {
    case "remove": {
        STB_Link_plan deleteAt _index;
        if (STB_Link_plan isEqualTo []) then {
            call STB_Link_resetPlan;
            [[]] call STB_Link_fnc_clear;
        };
        format ["STAGE %1 REMOVED",_index + 1] call _notify;
    };
    case "shift": {
        private _to = _index + _value;
        if (_to < 0 || {_to >= _count}) exitWith {};
        STB_Link_plan set [_index,STB_Link_plan select _to];
        STB_Link_plan set [_to,_entry];
        format ["%1   /   STAGE %2",toUpper ((_entry select 0) select 0),_to + 1] call _notify;
    };
    case "timer": {
        _entry set [3,_value];
        format ["STAGE %1   /   %2",_index + 1,["NO COUNTDOWN",format ["%1 s",_value]] select (_value > 0)] call _notify;
    };
};
STB_Link_revision = STB_Link_revision + 1;
