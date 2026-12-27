// Called by the existing 4 Hz display sync, including riflemen without a roster.
disableSerialization;
params ["_active"];
private _gear = [player,headgear player,goggles player];
private _now = CBA_missionTime;
if (_gear isNotEqualTo STB_Visr_systemGear || {!alive player}) then {
    STB_Visr_systemGear = _gear;
    STB_Visr_manual = false;
    STB_Visr_rebootEnd = 0;
    STB_Visr_diagEnd = 0;
};
private _ready = _active && {call STB_Visr_systemAvailable};
if (!_ready) then {
    STB_Visr_diagEnd = 0;
    STB_Visr_rebootEnd = 0;
};
private _key = "STB_Visr_faults_" + headgear player;
private _faults = +(player getVariable [_key,[0,0]]);
if (STB_Visr_rebootEnd > 0 && {_now >= STB_Visr_rebootEnd}) then {
    // Commit only after uninterrupted power. Preserve hits received during POST.
    {
        if (_x != 0 && {_x == (STB_Visr_rebootSnapshot select _forEachIndex)}) then {
            _faults set [_forEachIndex,0];
        };
    } forEach _faults;
    player setVariable [_key,_faults];
    STB_Visr_rebootEnd = 0;
    STB_Visr_diagEnd = _now + 5;
    [false] call STB_Visr_fnc_powerTone;
};
private _reboot = STB_Visr_rebootEnd > 0;
if (!STB_Visr_extendedFaults || {!(call STB_Visr_fnc_damageReady)}) then {_faults = [0,0]};
// A degraded tracker still scans. Only a timed outage takes it offline.
private _failed = [(_faults select 0) > _now,(_faults select 1) < 0 || {(_faults select 1) > _now}];
STB_Visr_auto = (_failed select 0) && {_failed select 1};
private _minimal = STB_Visr_auto || {STB_Visr_manual && {STB_Visr_mode != 0}};
private _jam = [false,false];
if (_active) then {
    {
        _x params ["_source","_radius","_tracker","_link"];
        if (!isNull _source && {_source getVariable ["STB_Visr_enabled",true]} &&
            {(getPosASL player) vectorDistance (getPosASL _source) <= _radius}) then {
            if (_tracker) then {_jam set [0,true]};
            if (_link) then {_jam set [1,true]};
        };
    } forEach (missionNamespace getVariable ["STB_Visr_jammers",[]]);
};
private _trackerDown = _reboot || {_minimal} || {_failed select 0} || {_jam select 0};
STB_Visr_offline = _reboot || {_minimal} || {_failed select 1} || {_jam select 1};
if (STB_Visr_offline) then {
    STB_Visr_check = [];
    STB_Visr_ammoUntil = 0;
    STB_Visr_notice = ["",0];
};
// Only restore controls we hid. Never toggle TCP itself or restart its handlers.
private _hidden = uiNamespace getVariable ["STB_Visr_hidden",[]];
private _bar = uiNamespace getVariable ["TCP_VISR_HEALTHBAR_CTRLGROUP",controlNull];
private _tcp = if (isNull _bar) then {displayNull} else {ctrlParent _bar};
private _mask = [];
if (_active && {!isNull _tcp}) then {
    if (_trackerDown) then {_mask pushBack (_tcp displayCtrl 300)};
    if (_reboot) then {
        _mask append [_bar,_tcp displayCtrl 1000,
            uiNamespace getVariable ["TCP_VISR_WEAPONS_CTRLGRP",controlNull],
            uiNamespace getVariable ["TCP_VISR_STAMINABAR_CTRLGROUP",controlNull]];
    };
};
{
    if (!isNull _x && {!(_x in _mask)} && {ctrlIDC _x != 300 || {player getVariable ["TCP_VISR_MOTIONTRACKER_ACTIVE",false]}}) then {
        _x ctrlShow true;
    };
} forEach _hidden;
_hidden = _hidden select {!isNull _x && {_x in _mask}};
{
    if (!isNull _x && {ctrlShown _x}) then {
        _x ctrlShow false;
        _hidden pushBackUnique _x;
    };
} forEach _mask;
uiNamespace setVariable ["STB_Visr_hidden",_hidden];
private _visible = _ready && {!visibleMap} && {cameraOn == player} && {!dialog};
// Own only our Draw handler. TCP continues to draw the real contacts.
private _map = controlNull;
if (_visible && {!_trackerDown} && {(_faults select 0) < 0} && {!isNull _tcp} &&
    {player getVariable ["TCP_VISR_MOTIONTRACKER_ACTIVE",false]}) then {
    private _group = _tcp displayCtrl 300;
    if (!isNull _group && {ctrlShown _group}) then {_map = _group controlsGroupCtrl 301};
};
private _previous = uiNamespace getVariable ["STB_Visr_noiseMap",controlNull];
if (_map != _previous) then {
    if (!isNull _previous) then {
        _previous ctrlRemoveEventHandler ["Draw",_previous getVariable "STB_Visr_noiseHandler"];
    };
    uiNamespace setVariable ["STB_Visr_noiseMap",_map];
    if (!isNull _map) then {
        _map setVariable ["STB_Visr_echo",[]];
        _map setVariable ["STB_Visr_noiseHandler",_map ctrlAddEventHandler ["Draw",STB_Visr_fnc_trackerNoise]];
    };
};
[_visible,_reboot,_minimal,_faults,_jam,_tcp] call STB_Visr_fnc_systemsHUD;
