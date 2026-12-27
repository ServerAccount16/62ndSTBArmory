// One inbound sample. Empty result means pending, never "out of range".
params ["_row","_local"];
_row params ["_unit","_reply","","_started"];
_reply params ["","_remote"];
_remote params ["_tx","_txStatus"];
_local params ["_rx","_rxStatus"];
if (_tx == "") exitWith {_txStatus};
if (_rx == "") exitWith {"RX " + _rxStatus};
if (((toLower _tx) find "acre_bf888s_id_") != 0 || {_tx == _rx}) exitWith {"INVALID ID"};
if (isNil "tre_sys_signal_fnc_getSignal" || {isNil "tre_sys_signal_fnc_getSignalCacheEntry"} ||
    {isNil "tre_sys_jamming_fnc_getSquelchLevel"} ||
    {isNil "tre_sys_jamming_fnc_applyJamming"}) exitWith {"TRE VERSION"};
if !([_tx] call tre_sys_data_fnc_isRadioInitialized) exitWith {""};
private _owner = [_tx] call tre_sys_radio_fnc_getRadioObject;
private _listener = [_rx] call tre_sys_radio_fnc_getRadioObject;
if (isNil "_owner" || {isNil "_listener"} || {_owner != _unit} || {_listener != player}) exitWith {""};
if !(([_tx] call tre_api_fnc_getRadioOnOffState) in [1,true]) exitWith {""};
private _channel = [_tx,"getCurrentChannel"] call tre_sys_data_fnc_dataEvent;
if (isNil "_channel" || {format ["CH %1",_channel + 1] != _txStatus}) exitWith {""};
private _match = [[_tx],[_rx],false] call tre_sys_modes_fnc_checkAvailability;
if !(_rx in ((_match select 0) select 1)) exitWith {"OTHER NET"};
private _from = [_tx,"getCurrentChannelData"] call tre_sys_data_fnc_dataEvent;
private _to = [_rx,"getCurrentChannelData"] call tre_sys_data_fnc_dataEvent;
private _mode = _from getVariable ["modulation",""];
if (_mode != (_to getVariable ["modulation",""])) exitWith {"MODE"};
if !(_mode in ["FM","NB","AM"] && {(_from getVariable ["encryption",-1]) == 0} &&
    {(_to getVariable ["encryption",-1]) == 0}) exitWith {"UNSUPPORTED"};
private _tone = _to getVariable ["CTCSSRx",-1];
if (_mode != "AM" && {!(_tone in [0,_from getVariable ["CTCSSTx",-2]])}) exitWith {"TONE"};
private _args = [_from getVariable ["frequencyTX",0],_from getVariable ["power",0],_rx,_tx];
if ((_args select 0) <= 0 || {(_args select 1) <= 0}) exitWith {"NO TX DATA"};

private _custom = STB_Link_scan select 6;
if (_custom != (!isNil "tre_sys_signal_customSignalFunc") ||
    {_custom && {tre_sys_signal_customSignalFunc isNotEqualTo (STB_Link_scan select 7)}}) exitWith {"MODEL CHANGED"};
if (_custom && {!(tre_sys_signal_customSignalFunc isEqualType {})}) exitWith {"BAD MODEL"};
if (_started isNotEqualTo [] && {_args isNotEqualTo _started}) exitWith {"CHANGED"};

// Drain older antenna work. A custom callback can return immediately or
// delegate to TRE's core, which returns the previous round while starting one.
private _entry = [_tx,_rx] call tre_sys_signal_fnc_getSignalCacheEntry;
if ((_entry select 0) != 0) exitWith {""};
if (!_custom && {_started isEqualTo []}) exitWith {
    _args call tre_sys_signal_fnc_getSignal;
    if ((_entry select 0) <= 0) exitWith {"NO SAMPLE"};
    _row set [3,_args];
    ""
};
if (!_custom && {(_entry select 1) < -500 || {(_entry select 2) == ""}}) exitWith {"NO SAMPLE"};
// The wrapper already applies jamming. Only the raw default cache needs it here.
private _signal = if (_custom) then {
    _args call tre_sys_signal_fnc_getSignal
} else {
    [_args,[_entry select 3,_entry select 1]] call tre_sys_jamming_fnc_applyJamming
};
if (_started isEqualTo []) then {
    _row set [3,_args];
};
if (_started isEqualTo [] && {(_entry select 0) > 0}) exitWith {""};
if (isNil "_signal" || {!(_signal isEqualTypeArray [0,0])}) exitWith {"BAD SAMPLE"};
_signal params ["_quality","_dbm"];
if (!(finite _quality) || {!(finite _dbm)} || {_quality < 0} || {_quality > 1}) exitWith {"BAD SAMPLE"};
if (_dbm < -500) exitWith {""};
private _jam = (missionNamespace getVariable ["tre_sys_jamming_jamCache",createHashMap]) getOrDefault [_rx,[]];
if ((_jam param [5,0]) > 0) exitWith {""};
private _threshold = [_rx] call tre_sys_jamming_fnc_getSquelchLevel;
if (_threshold >= 0) exitWith {"NO THRESHOLD"};
format ["%1 %2 dBm",["LOW","LINK"] select (_dbm >= _threshold),round _dbm]
