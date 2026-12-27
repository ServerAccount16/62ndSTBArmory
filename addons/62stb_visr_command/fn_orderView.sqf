// Runs at the native roster refresh rate, after the current seats are resolved.
STB_Link_badges = [];
private _index = call STB_Link_orderIndex;
if (_index < 0) exitWith {false};
private _mark = STB_Link_marks select _index;
if ((_mark select 10) != player) exitWith {false};
private _receipt = _mark select 6;
_receipt set [5,""];
private _level = (call STB_Link_fnc_authority) select 0;
if (_level == 0 || {(_mark select 3) != player} || {!(call STB_Link_active)}) exitWith {false};
private _answers = _receipt select 4;
private _seats = STB_Visr_currentOrder;
// If an acting leader returns to Team B, do not expose previous squad-wide data.
if (_level == 1 && {_answers findIf {(_seats find (_x select 0)) < 4} >= 0}) exitWith {false};
private _full = _level == 2;
if ((call STB_Link_fnc_faults) select 2) exitWith {
    _receipt set [5,"TACTICAL LINK OFFLINE"];
    _full
};
private _codes = [];
{
    _x params ["_unit","_code"];
    if (isNull _unit || {!alive _unit} || {!isPlayer _unit} || {group _unit != group player} ||
        {_code == "PENDING" && {_unit != player} && {!([player,_unit] call STB_Link_fnc_direct)}}) then {
        _code = "LOST";
    };
    _codes pushBack _code;
    if (!isNull _unit && {_unit in _seats}) then {STB_Link_badges pushBack [_unit,_code]};
} forEach _answers;
private _total = count _codes;
private _ack = {_x in ["ACK","POS","DONE"]} count _codes;
private _parts = [format ["ACK %1/%2",_ack,_total]];
{
    private _code = _x;
    private _n = {_x == _code} count _codes;
    if (_n > 0) then {
        private _label = ["UNCONFIRMED",_code] select (_code != "UNKNOWN");
        _parts pushBack format ["%1 %2",_label,_n];
    };
} forEach ["POS","DONE","WAIT","UNABLE","LOST","UNKNOWN"];
_receipt set [5,_parts joinString "   /   "];
_full
