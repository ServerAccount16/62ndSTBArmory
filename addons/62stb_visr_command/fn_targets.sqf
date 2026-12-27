private _current = [] call STB_Link_fnc_audience;
private _items = [];
{
    _x params ["_ref","_label","_people"];
    if ((_ref select 2) isEqualType "") then {_label = format ["%1  (%2)",_label,count _people]};
    if (_x isEqualTo _current) then {_label = _label + "  [current]"};
    private _action = ["STB_Link_target_" + str _forEachIndex,_label,"",{
        if (!(call STB_Link_active) || {[] call STB_Link_fnc_blocked}) exitWith {};
        private _target = [_this select 2,true] call STB_Link_fnc_audience;
        if (_target isEqualTo []) exitWith {};
        STB_Link_selection = _target select 0;
        STB_Link_notice = ["TARGET   /   " + toUpper (_target select 1),serverTime + 2,-1];
        call STB_Link_wake;
    },{true},{},_ref] call ace_interact_menu_fnc_createAction;
    _items pushBack [_action,[],player];
} forEach ((call STB_Link_fnc_authority) select 1);
_items
