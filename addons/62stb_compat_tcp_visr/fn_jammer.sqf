// Server publishes only changes to the field list, including for JIP clients.
params ["_logic","",["_active",true]];
if (!isServer || {isNull _logic}) exitWith {false};
private _fields = (missionNamespace getVariable ["STB_Visr_jammers",[]]) select {
    !isNull (_x select 0) && {(_x select 0) != _logic}
};
private _radius = _logic getVariable ["STB_Visr_radius",100];
private _tracker = _logic getVariable ["STB_Visr_tracker",true];
private _link = _logic getVariable ["STB_Visr_link",true];
if (_active && {_radius > 0} && {_tracker || {_link}}) then {
    _fields pushBack [_logic,_radius,_tracker,_link];
};
missionNamespace setVariable ["STB_Visr_jammers",_fields,true];
true
