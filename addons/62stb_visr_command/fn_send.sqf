// Each message, including a manual answer, needs its own direct path.
params ["_kind","_data",["_target",[]]];
if (!isMultiplayer || {!(call STB_Link_active)} || {STB_Visr_mode == 0} ||
    {(call STB_Link_fnc_faults) select 2}) exitWith {-1};
private _group = group player;
private _units = units _group;
private _key = "";
if (_target isNotEqualTo []) then {
    _key = (_target select 0) param [2,""];
    _units = _target select 2;
};
STB_Link_tx = STB_Link_tx + 1;
private _origin = getPosASL player;
private _near = _units select {[player,_x,_origin,["TX",_kind,STB_Link_tx]] call STB_Link_fnc_direct};
if (_near isEqualTo []) exitWith {-1};
[player,_group,STB_Link_tx,_kind,_data,_key,_near,serverTime,_origin] remoteExecCall ["STB_Link_fnc_route",2];
STB_Link_tx
