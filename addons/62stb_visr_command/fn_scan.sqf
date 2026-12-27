disableSerialization;
if (STB_Link_scan isNotEqualTo [] || {!(call STB_Link_active)} || {isNull findDisplay 46}) exitWith {};
if ([] call STB_Link_fnc_blocked) exitWith {};
private _targets = (units group player) select {isPlayer _x && {_x != player} && {alive _x}};
private _rows = _targets apply {[_x,[],"",[]]};
private _panel = (findDisplay 46) ctrlCreate ["RscStructuredText",-1];
_panel ctrlSetBackgroundColor [0.015,0.045,0.06,0.9];
_panel ctrlEnable false;
uiNamespace setVariable ["STB_Link_panel",_panel];
STB_Link_serial = STB_Link_serial + 1;
// Record the receiver's model even on a solo scan. A compiled function can
// include its source path in the first #line directive.
private _custom = !isNil "tre_sys_signal_customSignalFunc";
private _model = missionNamespace getVariable ["tre_sys_signal_customSignalFunc",{}];
private _description = "default";
if (_custom) then {
    private _preview = ((str _model select [0,180]) splitString toString [10,13]) joinString " ";
    _description = format ["custom %1 %2",typeName _model,_preview];
};
diag_log format ["62nd VISR 888S | scan %1 | model=%2",STB_Link_serial,_description];
STB_Link_scan = [player,group player,diag_tickTime,_rows,[false] call STB_Link_fnc_radio,-1,_custom,_model];
if (_targets isNotEqualTo []) then {
    ["STB_Link_request",[player,STB_Link_serial],_targets] call CBA_fnc_targetEvent;
};
[STB_Link_fnc_draw,0.1,[]] call CBA_fnc_addPerFrameHandler;
