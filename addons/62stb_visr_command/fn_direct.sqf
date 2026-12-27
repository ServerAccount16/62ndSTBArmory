// Every hop checks its own simulation. Also compare the sender's actual
// transmit position with the recipient, independent of remote interpolation.
params ["_a","_b",["_origin",[]],["_trace",[]]];
if (_a == _b || {!isPlayer _a} || {!isPlayer _b} || {!alive _a} || {!alive _b} ||
    {group _a != group _b}) exitWith {false};
private _radius = (round STB_Link_range) min 100;
private _dest = getPosASL _b;
private _live = (getPosASL _a) vectorDistance _dest;
private _sent = if (_origin isEqualTo []) then {_live} else {_origin vectorDistance _dest};
private _ok = _radius > 0 && {_live <= _radius} && {_sent <= _radius};
if (_trace isNotEqualTo [] && {!((_trace select 1) in ["roeKeep","renew"])}) then {
    _trace params ["_hop","_kind","_seq"];
    diag_log format ["62nd VISR DIRECT | %1 %2 #%3 | %4 to %5 | live=%6m sent=%7m limit=%8m | %9",
        _hop,_kind,_seq,netId _a,netId _b,_live toFixed 2,_sent toFixed 2,_radius,["BLOCK","PASS"] select _ok];
};
_ok
