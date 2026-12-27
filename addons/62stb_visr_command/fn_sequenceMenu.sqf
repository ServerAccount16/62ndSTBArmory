// Build the tree from the same order specs used for immediate designations.
private _node = {
    params ["_id","_title",["_op",""],["_data",[]],["_children",[]],["_icon",""]];
    private _run = {};
    if (_op != "") then {_run = {(_this select 2) call STB_Link_fnc_sequence}};
    private _action = ["STB_Link_seq_" + _id,_title,_icon,_run,{true},{},[_op,STB_Link_revision,_data]] call ace_interact_menu_fnc_createAction;
    [_action,_children,player]
};
private _count = count STB_Link_plan;
private _menu = [];
if !(call STB_Link_canCommand) exitWith {
    [["discard","Cancel sequence","cancel"] call _node]
};
private _current = [] call STB_Link_fnc_audience;
private _retarget = {
    params ["_index","_ref"];
    if (_current isEqualTo [] || {(_current select 0) isEqualTo _ref}) exitWith {[]};
    [["retarget","Assign to " + (_current select 1),"retarget",[_index,_current select 0]] call _node]
};
if (STB_Link_stage > 0) exitWith {
    private _label = "Finish sequence";
    if (STB_Link_stage < _count) then {
        private _next = STB_Link_plan select STB_Link_stage;
        _label = format ["Next %1/%2 - %3 / %4",STB_Link_stage + 1,_count,(_next select 0) select 0,_next select 5];
        _menu append ([STB_Link_stage,_next select 4] call _retarget);
        if ((_next select 3) > 0) then {_label = _label + format [" (%1 s)",_next select 3]};
    };
    _menu insert [0,[["advance",_label,"advance"] call _node]];
    _menu pushBack (["cancel","Cancel sequence","cancel"] call _node);
    _menu
};
if (_count < 8) then {
    private _add = [];
    private _tint = (call STB_Link_textColor) call BIS_fnc_colorRGBAtoHTML;
    {
        _add pushBack ([str _forEachIndex,_x select 0,"designate",_x,[],[_x select 2,_tint]] call _node);
    } forEach STB_Link_specs;
    _menu pushBack (["add",format ["Add stage %1",_count + 1],"",[],_add] call _node);
};
if (_count == 0) exitWith {_menu};
private _review = [];
private _durations = [0,3,5,10,30];
private _nav = !((call STB_Link_fnc_faults) select 1);
_durations pushBackUnique (round STB_Link_customSeconds);
{
    _x params ["_spec","_point","_dir","_seconds","_ref","_target"];
    private _i = _forEachIndex;
    private _title = format ["%1. %2 / %3",_i + 1,_spec select 0,_target];
    if (_nav && {!(_spec select 4)}) then {
        _title = _title + format ["  %1 m",round ((eyePos player) vectorDistance _point)];
        if (_dir >= 0) then {_title = _title + "  DIR " + ((str (1000 + _dir)) select [1,3])};
    };
    if (_seconds > 0) then {_title = _title + format ["  (%1 s)",_seconds]};
    private _times = [];
    {
        private _label = ["No countdown",format ["%1 seconds",_x]] select (_x > 0);
        if (_x == _seconds) then {_label = _label + "  [current]"};
        _times pushBack (["time" + str _x,_label,"timer",[_i,_x]] call _node);
    } forEach _durations;
    private _edit = [["clock","Countdown","",[],_times] call _node];
    _edit append ([_i,_ref] call _retarget);
    if (_i > 0) then {_edit pushBack (["up","Move earlier","shift",[_i,-1]] call _node)};
    if (_i + 1 < _count) then {_edit pushBack (["down","Move later","shift",[_i,1]] call _node)};
    _edit pushBack (["remove","Remove stage","remove",[_i]] call _node);
    _review pushBack (["stage" + str _i,_title,"",[],_edit] call _node);
} forEach STB_Link_plan;
_menu pushBack (["review","Review stages","",[],_review] call _node);
_menu pushBack (["start","Start - " + (((STB_Link_plan select 0) select 0) select 0),"advance"] call _node);
_menu pushBack (["discard","Discard draft","cancel"] call _node);
_menu
