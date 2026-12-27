disableSerialization;
params ["_display","_rows","_rgba"];
{
    _x params ["_slot","_tagCtrl","_valueCtrl","_chevron","_bar","_ammo","_lit","_glow"];
    (_rows select _slot) params ["_tag","_value","_down","_fullName","_ammoText"];
    private _visible = _tag != "";
    private _tint = if (_down) then {(STB_Visr_down select [0,3]) + [_rgba select 3]} else {_rgba};
    _ammo ctrlSetText _ammoText;
    _tagCtrl ctrlSetText _tag;
    private _speaker = if (_visible && {!_down}) then {STB_Visr_currentOrder select _slot} else {objNull};
    if (_speaker != (_lit getVariable ["STB_Visr_unit",objNull]) || {isNull _speaker}) then {
        {_x ctrlSetFade 1; _x ctrlCommit 0} forEach _glow;
        _lit setVariable ["STB_Visr_lit",false];
        _lit setVariable ["STB_Visr_unit",_speaker];
    };
    {_x ctrlSetText _tag} forEach _glow;
    _valueCtrl ctrlSetText _value;
    _tagCtrl ctrlSetTextColor _tint;
    _valueCtrl ctrlSetTextColor _tint;
    if (!isNull _chevron) then {_chevron ctrlShow _visible};
    _bar ctrlShow _visible;
    ((_display getVariable "STB_Visr_names") select _forEachIndex) params ["_idCtrl","_nameCtrl"];
    _idCtrl ctrlSetText (if (_visible) then {format ["0%1   %2",_slot+1,_tag]} else {""});
    _idCtrl ctrlSetTextColor _tint;
    _nameCtrl ctrlSetText _fullName;
    _nameCtrl ctrlSetTextColor _rgba;
} forEach (_display getVariable ["STB_Visr_liveControls",[]]);
