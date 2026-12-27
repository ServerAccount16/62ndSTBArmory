// Explicit targets fail closed. Only a fresh selection defaults to the largest permitted scope.
params [["_ref",[]],["_warn",false]];
private _choices = (call STB_Link_fnc_authority) select 1;
if (_ref isEqualTo [] && {STB_Link_selection isNotEqualTo []}) then {
    if ((STB_Link_selection select [0,2]) isEqualTo [player,group player]) then {
        _ref = STB_Link_selection;
    } else {
        STB_Link_selection = [];
    };
};
if (_ref isEqualTo [] && {_choices isNotEqualTo []}) exitWith {_choices select 0};
private _index = _choices findIf {(_x select 0) isEqualTo _ref};
if (_index >= 0) exitWith {_choices select _index};
if (_warn) then {
    STB_Link_notice = [["SELECT A VALID TARGET","COMMAND AUTHORITY LOST"] select (_choices isEqualTo []),serverTime + 2,-1];
    call STB_Link_wake;
};
[]
