// Local personal radio only. Never change the selected voice radio.
params ["_sending"];
if (isNil "tre_sys_data_radioData" || {isNil "acre_player"} || {acre_player != player}) exitWith {["","TRE WAIT"]};
private _gear = [player] call tre_sys_core_fnc_getGear;
private _ids = ([] call tre_api_fnc_getCurrentRadioList) select {
    ((toLower _x) find "acre_bf888s_id_") == 0 && {(toLower _x) in _gear}
};
_ids = (_ids apply {toLower _x}) arrayIntersect _gear;
if (_ids isEqualTo []) exitWith {["","NO 888S"]};
if (count _ids > 1) exitWith {["","MULTIPLE"]};
private _id = _ids select 0;
private _on = [_id] call tre_api_fnc_getRadioOnOffState;
if (isNil "_on" || {_on isEqualTo -1}) exitWith {["","TRE WAIT"]};
if !(_on in [1,true]) exitWith {["","POWER OFF"]};
private _reason = [player] call tre_sys_core_fnc_radioBlockedReason;
if (_reason == "underwater" || {_sending && {_reason != "" || {player getVariable ["tre_sys_core_isDisabledRadio",false]} || {player getVariable ["tre_sys_core_isDisabled",false]}}}) exitWith {["","BLOCKED"]};
if !([_id] call tre_sys_radio_fnc_canUnitReceive) exitWith {["","IN USE"]};
private _channel = [_id,"getCurrentChannel"] call tre_sys_data_fnc_dataEvent;
if (isNil "_channel") exitWith {["","TRE WAIT"]};
[_id,format ["CH %1",_channel + 1]]
