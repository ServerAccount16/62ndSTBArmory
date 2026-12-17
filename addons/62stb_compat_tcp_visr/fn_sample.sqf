params ["_unit"];
private _weapon = primaryWeapon _unit;
private _mags = -1;
private _rounds = 0;
if (_weapon != "") then {
    private _allowed = compatibleMagazines [_weapon,"this"];
    if (_allowed isNotEqualTo []) then {
        _mags = 0;
        {
            _x params ["_class","_count","_loaded"];
            if (!_loaded && {_count > 0} && {_class in _allowed}) then {
                _mags = _mags + 1;
                _rounds = _rounds + _count;
            };
        } forEach magazinesAmmoFull _unit;
    };
};
private _custom = "";
if (hasInterface && {_unit isEqualTo player}) then {_custom = STB_Visr_callsign};
[_unit,[_unit,_custom] call STB_Visr_fnc_tag,_mags,_rounds]
