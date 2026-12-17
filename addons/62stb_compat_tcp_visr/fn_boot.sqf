// A second keypress or an external TCP event cancels the pending handoff.
disableSerialization;
if (STB_Visr_shutdownHandler >= 0) then {[] call STB_Visr_fnc_shutdown};
params [["_preview",false]];
call STB_Visr_fnc_trackHelmet;
if (_preview && {visibleMap || {!alive player} || {player getVariable ["TCP_VISR_ACTIVE",false]}}) exitWith {};
if (STB_Visr_bootHandler >= 0 && {!STB_Visr_handoff}) exitWith {call STB_Visr_fnc_stopBoot; true};
// During the crossfade the key must still turn off the real HUD.
if (STB_Visr_handoff && {!(player getVariable ["TCP_VISR_ACTIVE",false])}) exitWith {true};
call STB_Visr_fnc_stopBoot;
if (player getVariable ["TCP_VISR_ACTIVE",false]) exitWith {
    private _current = uiNamespace getVariable ["TCP_VISR_CLASS",""];
    [] call STB_Visr_tcpToggle;
    if (STB_Visr_shutdownEnabled && {_current != ""} && {!visibleMap} && {alive player}
        && {!(player getVariable ["ACE_isUnconscious",false])} && {lifeState player != "INCAPACITATED"}) then {
        [_current] call STB_Visr_fnc_shutdown;
    };
    _current != ""
};
private _gear = [headgear player,goggles player];
private _warm = STB_Visr_bootedGear isNotEqualTo [];
if (!_preview && {!(missionNamespace getVariable ["TCP_VISR_ENABLED",false]) || {visibleMap} || {!alive player}
    || {player getVariable ["ACE_isUnconscious",false]} || {lifeState player == "INCAPACITATED"}}) exitWith {
    [] call STB_Visr_tcpToggle;
    false
};

// Match TCP's custom gear priority without touching its activation flags.
private _class = "";
{
    if (_x isEqualTypeParams ["",""] && {(_gear select 0) in _x || {(_gear select 1) in _x}}) exitWith {_class = _x select 1};
} forEach (parseSimpleArray (missionNamespace getVariable ["TCP_VISR_CUSTOM","[]"]));
if (_class == "") then {_class = getText (configFile >> "CfgWeapons" >> (_gear select 0) >> "tcp_visrRscTitlesClass")};
if (_class == "") then {_class = getText (configFile >> "CfgGlasses" >> (_gear select 1) >> "tcp_visrRscTitlesClass")};
if (!_preview && {_class == "" || {!isClass (configFile >> "RscTitles" >> _class)}}) exitWith {[] call STB_Visr_tcpToggle; false};

// One cue per manual start. The delayed TCP handoff never re-enters this path.
[false] call STB_Visr_fnc_powerTone;
if (!_preview && {_warm || {!STB_Visr_bootEnabled}}) exitWith {[] call STB_Visr_tcpToggle; true};

STB_Visr_bootLayer cutRsc ["STB_VisrBoot","PLAIN",0,false];
private _display = uiNamespace getVariable ["STB_Visr_bootDisplay",displayNull];
if (isNull _display) exitWith {if (!_preview) then {[] call STB_Visr_tcpToggle}; true};
if (_preview && {!isClass (configFile >> "RscTitles" >> _class)}) then {_class = "RscTCPVisrODST"};
[_display,_class,false] call STB_Visr_fnc_rimLayout;
STB_Visr_bootHandler = [{
    disableSerialization;
    params ["_args","_handle"];
    _args params ["_unit","_gear","_start","_preview","_class"];
    if (_handle != STB_Visr_bootHandler) exitWith {};
    private _display = uiNamespace getVariable ["STB_Visr_bootDisplay",displayNull];
    if (player != _unit || {!alive _unit} || {visibleMap} || {!_preview && {!(missionNamespace getVariable ["TCP_VISR_ENABLED",false])}}
        || {!STB_Visr_handoff && {_unit getVariable ["TCP_VISR_ACTIVE",false]}} || {_unit getVariable ["ACE_isUnconscious",false]}
        || {lifeState _unit == "INCAPACITATED"} || {_gear isNotEqualTo [headgear _unit,goggles _unit]})
        exitWith {call STB_Visr_fnc_stopBoot};

    private _t = diag_tickTime - _start;
    private _duration = [1.65,2.15] select _preview;
    if (_t >= _duration || {!_preview && {!STB_Visr_bootEnabled}} || {isNull _display}) exitWith {
        private _sent = STB_Visr_handoff;
        call STB_Visr_fnc_stopBoot;
        if (_preview) then {
            if (STB_Visr_shutdownEnabled && {_t >= _duration}) then {[_class] call STB_Visr_fnc_shutdown};
        } else {
            if (!_sent) then {[] call STB_Visr_tcpToggle};
        };
    };

    // Start TCP at peak scan brightness. The last half of the sweep overlaps
    // the native compass, tracker and health fill without touching their controls.
    private _p = _t / 1.65;
    if (!_preview && {!STB_Visr_handoff} && {_p >= 0.5}) then {
        STB_Visr_handoff = true;
        [] call STB_Visr_tcpToggle;
    };
    [_display,_p,false,STB_Visr_handoff] call STB_Visr_fnc_rimFrame;
},0,[player,_gear,diag_tickTime,_preview,_class]] call CBA_fnc_addPerFrameHandler;
true
