disableSerialization;
private _display = uiNamespace getVariable ["STB_Visr_display", displayNull];
private _class = uiNamespace getVariable ["TCP_VISR_CLASS",""];
call STB_Visr_fnc_trackHelmet;
// Only a new, validated activation consumes the boot for this wear cycle.
private _active = alive player && {player getVariable ["TCP_VISR_ACTIVE",false]}
    && {_class != ""} && {isClass (configFile >> "RscTitles" >> _class)};
if (_active && {!STB_Visr_wasActive}) then {
    STB_Visr_bootedGear = [headgear player];
    private _source = uiNamespace getVariable ["TCP_VISR_SOURCE",[]];
    if (_source isEqualType [] && {(_source param [2,-1]) == 603}) then {
        STB_Visr_bootedGear pushBack goggles player;
    };
};
STB_Visr_wasActive = _active;
[_active] call STB_Visr_fnc_systems;
private _show = STB_Visr_mode != 0 && {_active} && {!STB_Visr_offline}
    && {!visibleMap || {missionNamespace getVariable ["TCP_VISR_SHOWINMAP",false]}};
if (STB_Visr_check isNotEqualTo []) then {
    STB_Visr_check params ["","_end","_caller","_audience"];
    if (serverTime >= _end || {group player != STB_Visr_checkGroup} || {!(player in _audience)}
        || {!alive _caller} || {!isPlayer _caller} || {group _caller != group player} || {!alive player}) then {
        STB_Visr_check = [];
    };
    STB_Visr_ammoUntil = 0;
};
if (STB_Visr_flatlineState isNotEqualTo []) then {
    STB_Visr_flatlineState params ["_wearer","_squad","_last"];
    if (!_show || {!STB_Visr_flatlineEnabled} || {_wearer != player} || {_squad != group player}
        || {player getVariable ["ACE_isUnconscious",false]} || {lifeState player == "INCAPACITATED"}
        || {diag_tickTime - _last >= 3}) then {
        STB_Visr_flatlineLayer cutText ["","PLAIN",0];
        STB_Visr_flatlineState = [];
    };
};
private _role = 0;
private _rows = [];
if (_show) then {
    private _state = call STB_Visr_fnc_live;
    _role = _state select 0;
    _rows = _state select 1;
};
if (!_show || {_role == 0}) exitWith {
    if (!isNull _display) then {STB_Visr_layer cutText ["","PLAIN",0]};
};
if (isNull _display) then {
    STB_Visr_layer cutRsc ["STB_VisrPreview","PLAIN",0,true];
    _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
};
if (isNull _display) exitWith {};
private _until = _display getVariable ["STB_Visr_namesUntil",0];
if (_until > 0 && {diag_tickTime >= _until}) then {call STB_Visr_fnc_showRoster};
private _rgba = [
    profileNamespace getVariable ["IGUI_TEXT_RGB_R",0.87],
    profileNamespace getVariable ["IGUI_TEXT_RGB_G",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_B",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]
];
private _key = [_class,_role,STB_Visr_readout,STB_Visr_scale,STB_Visr_offset,STB_Visr_lines,
    STB_Visr_warn,STB_Visr_down,_rgba,safeZoneW,safeZoneH,pixelW,pixelH];
if (_key isNotEqualTo (_display getVariable ["STB_Visr_key",[]])) then {
    _display setVariable ["STB_Visr_key",_key];
    [_display,_rgba,_role] call STB_Visr_fnc_layout;
    _display setVariable ["STB_Visr_rows",[]];
};
if (_rows isNotEqualTo (_display getVariable ["STB_Visr_rows",[]])) then {
    [_display,_rows,_rgba] call STB_Visr_fnc_update;
    _display setVariable ["STB_Visr_rows",_rows];
};
private _open = diag_tickTime < STB_Visr_ammoUntil;
if (!isNil "STB_Visr_orderOverlay") then {
    [_display,_role,_rgba,_open] call STB_Visr_orderOverlay;
};
private _caption = _display getVariable "STB_Visr_caption";
if (_open != (_display getVariable ["STB_Visr_ammoOpen",false])) then {
    _display setVariable ["STB_Visr_ammoOpen",_open];
    {
        (_x select 5) ctrlSetFade ([1,0] select _open);
        (_x select 5) ctrlCommit 0.22;
    } forEach (_display getVariable "STB_Visr_liveControls");
};
if (STB_Visr_check isNotEqualTo []) then {
    if (isNil "STB_Visr_liveAnimator") then {
        STB_Visr_liveAnimator = [STB_Visr_fnc_status,0] call CBA_fnc_addPerFrameHandler;
    };
} else {
    private _notice = missionNamespace getVariable ["STB_Visr_notice",["",0]];
    private _title = if (diag_tickTime < (_notice select 1)) then {_notice select 0} else {""};
    if (_open) then {_title = ["SPARE MAGAZINES","SPARE MAGAZINES / ROUNDS"] select STB_Visr_detail};
    if (ctrlText _caption != _title) then {_caption ctrlSetText _title};
};
