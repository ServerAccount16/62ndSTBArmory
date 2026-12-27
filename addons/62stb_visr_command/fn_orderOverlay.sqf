// Attach each picture to the life of its callsign control. Layout rebuilds
// delete both. TCP squad damage moves the whole display, including these icons.
disableSerialization;
params ["_display","_role","_rgba","_ammo"];
private _show = _role in [1,2] && {STB_Link_badges isNotEqualTo []} &&
    {!_ammo} && {STB_Visr_check isEqualTo []} && {!visibleMap} &&
    {(_display getVariable ["STB_Visr_namesUntil",0]) == 0};
{
    _x params ["_slot","_tag"];
    private _icon = _tag getVariable ["STB_Link_badge",controlNull];
    private _unit = STB_Visr_currentOrder select _slot;
    private _idx = -1;
    if (_show && {!isNull _unit}) then {
        _idx = STB_Link_badges findIf {(_x select 0) == _unit};
    };
    if (_idx < 0) then {
        if (!isNull _icon) then {_icon ctrlShow false};
    } else {
        if (isNull _icon) then {
            _icon = _display ctrlCreate ["RscPicture",-1];
            _icon ctrlEnable false;
            _tag setVariable ["STB_Link_badge",_icon];
            // Use the saved unshifted origin if an impact is already in progress.
            (_tag getVariable ["STB_Visr_impact_origin",ctrlPosition _tag]) params ["_left","_top","_w","_h"];
            private _sx = _w / 84;
            private _sy = _h / 26;
            private _offset = [0,28] select (_slot in [0,4]);
            _icon ctrlSetPosition [_left+(32+_offset)*_sx,_top-17*_sy,20*_sx,20*_sy];
        };
        private _code = (STB_Link_badges select _idx) select 1;
        private _path = format ["\z\62stb\addons\62stb_visr_command\ui\reply_%1.paa",toLower _code];
        if (ctrlText _icon != _path) then {_icon ctrlSetText _path};
        private _color = +_rgba;
        if (_code in ["UNABLE","LOST"]) then {_color = call STB_Link_errorColor};
        if (_code == "UNKNOWN") then {_color set [3,0.6 * (_rgba select 3)]};
        _icon ctrlSetTextColor _color;
        _icon ctrlShow true;
        _icon ctrlCommit 0;
    };
} forEach (_display getVariable ["STB_Visr_liveControls",[]]);
