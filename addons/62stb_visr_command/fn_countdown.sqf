// One absolute deadline. A zero duration aborts without scheduling any later execute.
params ["_seconds",["_linked",false]];
private _now = serverTime;
if (_seconds == 0) exitWith {
    if !(call STB_Link_running) exitWith {};
    STB_Link_timer params ["","_label","","","","_originalExpiry"];
    if ((STB_Link_timer select 8) == player) then {
        ["abort",[STB_Link_timer select 9],STB_Link_timer select 7] call STB_Link_fnc_send;
    };
    if (_label != "") then {
        private _index = call STB_Link_orderIndex;
        if (_index >= 0) then {(STB_Link_marks select _index) set [2,_originalExpiry]};
    };
    STB_Link_timer set [0,_now];
    STB_Link_timer set [6,true];
};
if (_seconds < 1 || {_seconds > 120} || {call STB_Link_running} || {!(call STB_Link_canDesignate)}) exitWith {};
if ([] call STB_Link_fnc_blocked) exitWith {};
private _deadline = _now + _seconds;
private _label = "";
private _originalExpiry = 0;
private _index = call STB_Link_orderIndex;
if (_linked && {_index < 0 || {((STB_Link_marks select _index) select 10) != player}}) exitWith {};
private _ref = [];
if (_linked) then {_ref = ((STB_Link_marks select _index) select 9) select 0};
private _target = [_ref,true] call STB_Link_fnc_audience;
if (_target isEqualTo []) exitWith {};
private _linkedId = -1;
if (_linked) then {
    private _mark = STB_Link_marks select _index;
    _linkedId = _mark select 11;
    _target = _mark select 9;
    _label = toUpper ((_mark select 0) select 0);
    _originalExpiry = _mark select 2;
    // Keep a short-lived designation visible through EXECUTE.
    _mark set [2,_originalExpiry max (_deadline + 3)];
};
private _serial = ["timer",[_deadline,_linkedId],_target] call STB_Link_fnc_send;
STB_Link_timer = [_deadline,_label,player,headgear player,goggles player,_originalExpiry,false,_target,player,_serial];
call STB_Link_wake;
