params ["_unit",["_custom",""]];
private _clean = {
    toString ((toArray (toUpper _this)) select {(_x >= 65 && {_x <= 90}) || {_x >= 48 && {_x <= 57}}})
};
private _tag = _custom call _clean;
if (count _tag in [3,4]) exitWith {_tag};
// "Cpl. J. Rourke" -> ROUR. Ignore trailing bracketed unit tags.
private _parts = ((name _unit) splitString " ") select {(_x select [0,1]) != "["};
if (_parts isEqualTo []) exitWith {""};
((_parts select -1) call _clean) select [0,4]
