disableSerialization;
params ["_slots",["_reason","CANCELLED"]];
if ("order" in _slots) then {
    private _index = STB_Link_marks findIf {((_x select 0) select 3) == "order"};
    if (_index >= 0) then {
        private _mark = STB_Link_marks select _index;
        private _entry = (_mark select 6) select 6;
        if (serverTime >= (_mark select 2)) then {_reason = "EXPIRED"};
        _entry set [4,_reason];
        if ((_mark select 10) != player && {_reason in ["CANCELLED","INTERRUPTED","REPLACED"]}) then {
            private _issuer = _mark select 10;
            ["reply",[_issuer,_mark select 11,"LOST"],[[],"",[_issuer]]] call STB_Link_fnc_send;
        };
        if ((_mark select 10) == player && {(_mark select 13) == group player} && {_reason != "EXPIRED"}) then {
            ["close",[_mark select 11,_reason],_mark select 9] call STB_Link_fnc_send;
        };
    };
    {ctrlDelete _x} forEach (uiNamespace getVariable ["STB_Link_incoming",[]]);
    uiNamespace setVariable ["STB_Link_incoming",nil];
};
// Cancel before removing the linked marker. Signals never invalidate an order.
if ("order" in _slots && {STB_Link_timer isNotEqualTo []} && {(STB_Link_timer select 1) != ""} &&
    {serverTime < (STB_Link_timer select 0)}) then {
    [0] call STB_Link_fnc_countdown;
};
STB_Link_marks = STB_Link_marks select {!(((_x select 0) select 3) in _slots)};
if (STB_Link_marks isEqualTo [] && {STB_Link_plan isEqualTo []} && {STB_Link_markerHandle >= 0}) then {
    [STB_Link_markerHandle] call CBA_fnc_removePerFrameHandler;
    STB_Link_markerHandle = -1;
};
{
    private _key = "STB_Link_controls_" + _x;
    private _controls = uiNamespace getVariable [_key,[]];
    uiNamespace setVariable [_key,nil];
    {ctrlDelete _x} forEach _controls;
} forEach _slots;
