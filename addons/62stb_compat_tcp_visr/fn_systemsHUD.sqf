// Build the live readout at sync speed. Only the short entrance and reboot animate.
disableSerialization;
params ["_visible","_reboot","_minimal","_faults","_jam","_tcp"];
private _display = uiNamespace getVariable ["STB_Visr_systemDisplay",displayNull];
private _now = CBA_missionTime;
private _detail = _now < STB_Visr_diagEnd;
private _alert = _minimal || {true in _jam} || {_faults findIf {_x < 0 || {_x > _now}} >= 0};
if (!_visible || {!_reboot && {!_detail} && {!_alert}}) exitWith {
    if (!isNull _display) then {STB_Visr_systemLayer cutText ["","PLAIN",0]};
};
private _view = [0,1] select _detail;
if (_reboot) then {_view = 2};
private _key = [_view,STB_Visr_systemGear,safeZoneW,safeZoneH,pixelW,pixelH,STB_Visr_scale];
private _new = isNull _display || {(_display getVariable ["layout",[]]) isNotEqualTo _key};
if (_new) then {
    STB_Visr_systemLayer cutRsc ["STB_VisrSystems","PLAIN",0,true];
    _display = uiNamespace getVariable ["STB_Visr_systemDisplay",displayNull];
};
if (isNull _display) exitWith {};
private _rgba = [
    profileNamespace getVariable ["IGUI_TEXT_RGB_R",0.87],
    profileNamespace getVariable ["IGUI_TEXT_RGB_G",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_B",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]
];
private _warn = (STB_Visr_warn select [0,3]) + [_rgba select 3];
private _mode = ["STANDARD","DEGRADED"] select _minimal;
if (STB_Visr_auto) then {_mode = "DEGRADED / AUTO"};
private _rows = [["VISR    /    DIAGNOSTICS",_mode,_minimal]];
private _flags = [];
if (_minimal) then {_flags pushBack _mode};
private _tracks = missionNamespace getVariable ["STB_Visr_impact_tracks",[]];
if (!_reboot) then {
    {
        private _i = _forEachIndex;
        private _advanced = [2,4] find _i;
        private _status = [];
        if (_advanced >= 0) then {
            private _until = _faults select _advanced;
            if (_jam select _advanced) then {_status pushBack "JAMMED"};
            if (_until > _now) then {_status pushBack format ["OFFLINE %1s",ceil (_until - _now)]};
            if (_until < 0) then {_status pushBack "DEGRADED"};
            if (_status isNotEqualTo []) then {
                _flags pushBack format ["%1 %2",["TRK","LINK"] select _advanced,_status select 0];
            };
            if (_minimal && {_status isEqualTo []}) then {_status pushBack "STANDBY"};
        };
        if (_detail) then {
            private _track = _tracks param [_i,[]];
            if (_status isEqualTo [] && {_track isNotEqualTo []} && {_now < (_track select 1)}) then {_status pushBack "UNSTABLE"};
            if (_status isEqualTo [] && {_i < 4}) then {
                private _ctrl = controlNull;
                if (!isNull _tcp) then {
                    _ctrl = [uiNamespace getVariable ["TCP_VISR_WEAPONS_CTRLGRP",controlNull],
                        uiNamespace getVariable ["TCP_VISR_HEALTHBAR_CTRLGROUP",controlNull],
                        _tcp displayCtrl 300,_tcp displayCtrl 1000] select _i;
                };
                if (isNull _ctrl || {!ctrlShown _ctrl}) then {_status pushBack "OFF"};
            };
            private _bad = _status isNotEqualTo [];
            if (!_bad) then {_status pushBack "ONLINE"};
            _rows pushBack [_x,_status joinString " / ",_bad];
        };
    } forEach ["01    WEAPON DATA","02    HEALTH","03    MOTION TRACKER","04    COMPASS","05    TACTICAL LINK"];
};
_display setVariable ["readout",[_rows,_flags joinString "   /   ",_rgba,_warn]];
if (_new) then {
    _display setVariable ["layout",_key];
    private _lines = [];
    for "_i" from 1 to ([1,6,2] select _view) do {
        private _line = _display ctrlCreate ["RscStructuredText",-1];
        _line ctrlSetBackgroundColor [0,0,0,0];
        _lines pushBack _line;
    };
    private _bars = [];
    if (_view > 0) then {
        for "_i" from 1 to ([1,24] select _reboot) do {
            _bars pushBack (_display ctrlCreate ["RscText",-1]);
        };
    };
    if (_reboot) then {
        _display setVariable ["wearerTag",[player,STB_Visr_callsign] call STB_Visr_fnc_tag];
        [_display,uiNamespace getVariable ["TCP_VISR_CLASS",""],false] call STB_Visr_fnc_rimLayout;
    };
    _display setVariable ["parts",[_lines,_bars,_now]];
    if (_view > 0) then {
        private _handle = [STB_Visr_fnc_systemsFrame,0.025,[]] call CBA_fnc_addPerFrameHandler;
        _display setVariable ["anim",_handle];
    };
};
if (_new || {isNil {_display getVariable "anim"}}) then {[[],-1] call STB_Visr_fnc_systemsFrame};
