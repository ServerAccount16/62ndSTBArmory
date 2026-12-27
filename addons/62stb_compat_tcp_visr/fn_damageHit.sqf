disableSerialization;
params ["_level"];
if (_level < (missionNamespace getVariable ["STB_Visr_damageMinimum",1])) exitWith {};
if (!(call STB_Visr_fnc_damageReady) || {!(_level in [1,2,3])}) exitWith {};
private _keys = ["TCP_VISR_WEAPONS_CTRLGRP","TCP_VISR_HEALTHBAR_CTRLGROUP"];
if (!isNull (uiNamespace getVariable ["TCP_VISR_STAMINABAR_CTRLGROUP",controlNull])) then {
    _keys pushBack "TCP_VISR_STAMINABAR_CTRLGROUP";
};
private _groups = _keys apply {uiNamespace getVariable [_x,controlNull]};
if (_groups findIf {isNull _x} >= 0) exitWith {};
private _tcp = ctrlParent (_groups select 0);
// Tracks 0..3 are TCP groups. Track 4 drives the separate Armory display.
// Keep optional stamina last in the control list, linked to the health track.
_groups insert [2,[_tcp displayCtrl 300,_tcp displayCtrl 1000]];
if (!isNil "STB_Visr_impact_frame" && {_groups isNotEqualTo (uiNamespace getVariable "STB_Visr_impact_groups")}) then {
    call STB_Visr_fnc_damageStop;
};
if (isNil "STB_Visr_impact_frame") then {
    uiNamespace setVariable ["STB_Visr_impact_groups",_groups];
    STB_Visr_impact_base = _groups apply {if (isNull _x) then {1} else {ctrlFade _x}};
    STB_Visr_impact_pos = _groups apply {if (isNull _x) then {[0,0,0,0]} else {ctrlPosition _x}};
    STB_Visr_impact_next = [0,0,0,0,0];
    STB_Visr_impact_tracks = [[],[],[],[],[]];
    STB_Visr_impact_noise = [0,0,0,0,0];
    uiNamespace setVariable ["STB_Visr_impact_strips",[[],[],[],[],[]]];
    STB_Visr_impact_frame = [STB_Visr_fnc_damageFrame,0,[player,headgear player,_keys]] call CBA_fnc_addPerFrameHandler;
};
private _now = CBA_missionTime;
private _interrupt = missionNamespace getVariable ["STB_Visr_damageInterrupt",true];
private _durationScale = missionNamespace getVariable ["STB_Visr_damageDuration",1];
private _enabled = ["STB_Visr_damageWeapons","STB_Visr_damageHealth","STB_Visr_damageTracker","STB_Visr_damageCompass","STB_Visr_damageSquad"] apply {
    missionNamespace getVariable [_x,true]
};
private _masked = uiNamespace getVariable ["STB_Visr_hidden",[]];
private _pool = [0,1,2,3] select {
    private _ctrl = _groups select _x;
    !isNull _ctrl && {ctrlShown _ctrl || {_ctrl in _masked}} && {(STB_Visr_impact_base select _x) < 1}
};
private _hud = uiNamespace getVariable ["STB_Visr_display",displayNull];
// Riflemen can use the command link without a persistent squad roster.
if (!isNull _hud || {STB_Visr_mode != 0 && {missionNamespace getVariable ["STB_Visr_commandDamage",false]}}) then {_pool pushBack 4};
_pool = _pool select {(_enabled select _x) && {_interrupt || {(STB_Visr_impact_tracks select _x) isEqualTo []}}};
private _targets = [];
private _count = (count _pool) min ([0,1,2 + floor random 3,5] select _level);
while {count _targets < _count} do {
    _targets pushBack (_pool deleteAt (floor random (count _pool)));
};
[_level,_targets] call STB_Visr_fnc_systemsHit;
// TCP uses the player's HUD text channels. The overlay supplies its own fallback.
STB_Visr_impact_color = [
    profileNamespace getVariable ["IGUI_TEXT_RGB_R",0],
    profileNamespace getVariable ["IGUI_TEXT_RGB_G",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_B",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]
];
{
    // Protected tracks finish on their original timeline.
    private _active = _x isNotEqualTo [] && {_now < (_x select 1)};
    if (_forEachIndex in _targets || {_active && {_interrupt} && {_enabled select _forEachIndex}}) then {
        private _remaining = if (_active) then {(_x select 1) - _now} else {0};
        private _duration = ([0,0.75,1.65,3] select _level) * (0.79 + random 0.44) * _durationScale;
        private _span = 4 min ((_duration max _remaining) + ((0.45 * _durationScale) min (0.6 * _remaining)));
        private _initial = STB_Visr_impact_noise select _forEachIndex;
        private _peak = [1,0.48 + random 0.36] select (_level == 1 && {!_active});
        private _burst = (0.11 + random 0.19) min (_span * 0.4);
        private _reconnect = (0.2 + random 0.46) min (_span * 0.48);
        private _delay = [random 0.065,0] select (_active || {_forEachIndex == (_targets param [0,-1])});
        private _start = _now + _delay;
        // Choose a dominant fault per subsystem: displacement, dropout or tearing.
        private _style = floor random 3;
        // An interrupted fault retains its severity until that system recovers.
        private _severity = _level;
        if (_active) then {_severity = _level max (_x param [8,0])};
        STB_Visr_impact_tracks set [_forEachIndex,[_start + _burst,_start + _span,_initial,_peak,_reconnect,selectRandom [-1,1],_style,_start,_severity]];
        STB_Visr_impact_next set [_forEachIndex,_start];
    };
} forEach STB_Visr_impact_tracks;
