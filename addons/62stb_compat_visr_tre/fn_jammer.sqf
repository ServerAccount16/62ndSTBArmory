// Server-only Eden wrapper. TRE owns propagation, global replication and JIP.
params ["_logic","",["_active",true]];
if !(_this call STB_Visr_fnc_jammer) exitWith {false};

// Module reactivation must never stack transmitters or leave a previous poller.
private _old = _logic getVariable ["STB_VisrTRE_instance",[]];
if (_old isNotEqualTo []) then {
    _old params ["_oldId","_oldHandle"];
    [_oldHandle] call CBA_fnc_removePerFrameHandler;
    [_oldId] call tre_api_fnc_removeJammer;
    _logic setVariable ["STB_VisrTRE_instance",nil];
};
if (!_active || {!(_logic getVariable ["STB_Visr_radioJam",false])}) exitWith {true};

private _power = _logic getVariable ["STB_Visr_radioPower",35];
private _band = [_logic getVariable ["STB_Visr_radioLow",400],_logic getVariable ["STB_Visr_radioHigh",401]];
private _on = _logic getVariable ["STB_Visr_enabled",true];
private _id = [_logic,_power,_band,[],true,-1,_on] call tre_api_fnc_addJammer;
if (_id == "") exitWith {
    diag_log format ["62nd VISR | TRE rejected jammer %1 at %2 W, %3 MHz. Check TRE RPT. VISR settings still apply.",_logic,_power,_band];
    false
};

// Follow the same mission switch as the VISR field. Only send state changes.
private _handle = [{
    params ["_args","_handle"];
    _args params ["_logic","_id","_last"];
    if (isNull _logic) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        [_id] call tre_api_fnc_removeJammer;
    };
    private _next = _logic getVariable ["STB_Visr_enabled",true];
    if (_next != _last) then {
        if ([_id,_next] call tre_api_fnc_setJammerState) then {
            _args set [2,_next];
        } else {
            [_handle] call CBA_fnc_removePerFrameHandler;
            _logic setVariable ["STB_VisrTRE_instance",nil];
            diag_log format ["62nd VISR | TRE jammer %1 no longer registered",_id];
        };
    };
},0.25,[_logic,_id,_on]] call CBA_fnc_addPerFrameHandler;
_logic setVariable ["STB_VisrTRE_instance",[_id,_handle]];
diag_log format ["62nd VISR | TRE jammer %1 at %2 W, %3 MHz, enabled=%4",_id,_power,_band,_on];
true
