disableSerialization;
params ["","_handle"];
STB_Link_scan params ["_caller","_group","_start","_rows","_local","_done"];
private _panel = uiNamespace getVariable ["STB_Link_panel",controlNull];
private _now = diag_tickTime;
if (isNull _panel || {player != _caller} || {group player != _group} || {!(call STB_Link_active)} ||
    {STB_Visr_mode == 0} || {call STB_Visr_linkDown} || {visibleMap} || {_now - _start > 14} || {_done >= 0 && {_now - _done > 9}}) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
    ctrlDelete _panel;
    uiNamespace setVariable ["STB_Link_panel",nil];
    STB_Link_scan = [];
};
if (_done >= 0) exitWith {};
private _expired = _now - _start > 4;
private _range = (round STB_Link_range) min 100;
private _text = format ["<t color='#92e6fb'>VISR   /   INBOUND 888S</t><t align='right'>%1</t><br/>",_local select 1];
_text = _text + format ["<t size='0.85' color='#afbcc4'>Helmet radius %1 m</t><t align='right' size='0.85'>Radio estimate</t><br/>",_range];
private _pending = false;
private _unchanged = ([false] call STB_Link_fnc_radio) isEqualTo _local;
{
    _x params ["_unit","_reply","_result"];
    private _tag = if (isNull _unit) then {"----"} else {[_unit] call STB_Visr_fnc_tag};
    private _valid = alive _unit && {isPlayer _unit} && {group _unit == _group};
    private _distance = (getPosASL player) vectorDistance (getPosASL _unit);
    private _direct = "?";
    if (!_valid) then {
        _result = "LEFT";
        _direct = "-";
    } else {
        if (_reply isNotEqualTo []) then {
            _tag = _reply select 2;
            _direct = ["-","DIRECT"] select ((_reply select 0) && {[player,_unit] call STB_Link_fnc_direct});
            if (!_unchanged) then {_result = "RX CHANGED"};
            if (_result == "") then {_result = [_x,_local] call STB_Link_fnc_probe};
        };
    };
    if (_result == "" && {_expired}) then {
        _result = ["UNKNOWN","NO REPLY"] select (_reply isEqualTo []);
    };
    _x set [2,_result];
    if (_result == "") then {_pending = true; _result = "..."};
    private _color = ["#ffce91","#8fe6bd"] select ((_result find "LINK ") == 0);
    if (_forEachIndex < 8) then {
        _text = _text + format ["<t>%1   %2 m   %3</t><t align='right' color='%4'>%5</t><br/>",_tag,round _distance,_direct,_color,_result];
    };
    _x set [4,format ["%1 %2m helmet=%3 radio=%4",_tag,round _distance,_direct,_result]];
} forEach _rows;
if (_rows isEqualTo []) then {_text = _text + "No other live squad players<br/>"};
if (count _rows > 8) then {_text = _text + "Full squad in RPT<br/>"};
if (!_pending) then {
    STB_Link_scan set [5,_now];
    diag_log format ["62nd VISR 888S | RX %1 | radius %2m | %3",_local select 1,_range,(_rows apply {_x select 4}) joinString " | "];
};
private _width = 0.84;
_panel ctrlSetPosition [0.5 - _width / 2,safeZoneY + safeZoneH * 0.14,_width,0.6];
_panel ctrlCommit 0;
_panel ctrlSetStructuredText parseText _text;
_panel ctrlSetPositionH (ctrlTextHeight _panel + 0.015);
_panel ctrlCommit 0;
