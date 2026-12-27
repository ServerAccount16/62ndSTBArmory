// Remote endpoint. Resolve permissions on the server, never from the sender's view.
if (!isServer || {!isRemoteExecuted} || {isRemoteExecutedJIP}) exitWith {};
if (count _this != 9) exitWith {};
params ["_from","_group","_seq","_kind","_data","_key","_requested","_time","_origin"];
if !(_this isEqualTypeParams [objNull,grpNull,0,"",[],_key,[],0,[]]) exitWith {};
if (count _origin != 3 || {!(_origin isEqualTypeAll 0)}) exitWith {};
if (!isPlayer _from || {owner _from != remoteExecutedOwner} || {group _from != _group} ||
    {!alive _from} || {lifeState _from == "INCAPACITATED"} || {_from getVariable ["ACE_isUnconscious",false]} ||
    {abs (serverTime - _time) > 5} || {_seq <= (_from getVariable ["STB_Link_routed",0])}) exitWith {};
_from setVariable ["STB_Link_routed",_seq];
private _near = (units _group) select {_x in _requested && {[_from,_x,_origin,["SERVER",_kind,_seq]] call STB_Link_fnc_direct}};
if (_near isEqualTo []) exitWith {};
private _scope = [];
private _label = "";
private _level = 0;
if (_kind in ["order","timer","roe","roeKeep","renew"]) then {
    private _authority = [_from,true] call STB_Link_fnc_scope;
    _level = _authority select 0;
    private _choices = _authority select 1;
    private _i = _choices findIf {((_x select 0) select 2) isEqualTo _key};
    if (_i >= 0) then {
        _scope = (_choices select _i) select 2;
        _label = (_choices select _i) select 1;
    };
};
private _active = _from getVariable ["STB_Link_sentOrder",[-1,[]]];
private _targets = [];
switch (_kind) do {
    case "order";
    case "signal": {
        if !(_data isEqualTypeParams ["",[],0,0,"",0,""]) exitWith {};
        _data params ["_name","_point","_dir","_expires","_stage","_id","_tag"];
        private _catalog = call STB_Link_fnc_catalog;
        private _i = _catalog findIf {(_x select 0) == _name};
        if (_i < 0 || {count _point != 3} || {!(_point isEqualTypeAll 0)} ||
            {_expires <= serverTime}) exitWith {};
        private _spec = _catalog select _i;
        if (((_spec select 2) == "order") != (_kind == "order")) exitWith {};
        if (_stage != "" && {_kind != "order" || {count _stage != 3} ||
            {(_stage select [1,1]) != "/"} || {parseNumber (_stage select [0,1]) < 1} ||
            {parseNumber (_stage select [2,1]) > 8} ||
            {parseNumber (_stage select [0,1]) > parseNumber (_stage select [2,1])}}) exitWith {};
        if (_spec param [3,false]) then {_data set [1,getPosASL _from]};
        if (_kind == "order") then {
            _targets = _near arrayIntersect _scope;
            _from setVariable ["STB_Link_sentOrder",[_id,_targets]];
        } else {
            _targets = _near;
        };
        _data set [6,[_from,_tag] call STB_Visr_fnc_tag];
        _data set [3,_expires min (_time + (_spec select 1))];
    };
    case "reply": {
        if !(_data isEqualTypeParams [objNull,0,""]) exitWith {};
        _data params ["_issuer","_id","_code"];
        if (!(_issuer in _near) || {!(_code in ["PENDING","ACK","WAIT","POS","DONE","UNABLE","LOST"])}) exitWith {};
        private _issued = _issuer getVariable ["STB_Link_sentOrder",[-1,[]]];
        if ((_issued select 0) == _id && {_from in (_issued select 1)}) then {_targets = [_issuer]};
    };
    case "renew";
    case "close": {
        if (_kind == "close" && {!((_data param [1,""]) in ["CANCELLED","INTERRUPTED","COMPLETED","REPLACED"])}) exitWith {};
        if ((_active select 0) != (_data select 0)) exitWith {};
        _targets = _near arrayIntersect (_active select 1);
        if (_kind == "renew") then {_targets = _targets arrayIntersect _scope} else {
            _from setVariable ["STB_Link_sentOrder",nil];
        };
    };
    case "timer": {
        if !(_data isEqualTypeParams [0,0]) exitWith {};
        _data params ["_deadline","_linked"];
        if (_deadline <= serverTime || {_deadline > _time + 121}) exitWith {};
        _targets = _near arrayIntersect _scope;
        if (_linked >= 0) then {
            _targets = if ((_active select 0) == _linked) then {_targets arrayIntersect (_active select 1)} else {[]};
        };
        _from setVariable ["STB_Link_sentTimer",[_seq,_targets]];
    };
    case "abort": {
        private _timer = _from getVariable ["STB_Link_sentTimer",[-1,[]]];
        if ((_timer select 0) == (_data select 0)) then {_targets = _near arrayIntersect (_timer select 1)};
    };
    case "roe": {
        if (_level == 2 && {_data in [["",""],["FREE","WEAPONS FREE"],["TIGHT","WEAPONS TIGHT"],["RFO","RETURN FIRE ONLY"],["HOLD","HOLD FIRE"]]}) then {
            _targets = _near arrayIntersect _scope;
            _from setVariable ["STB_Link_sentROE",[_seq,_targets]];
        };
    };
    case "roeKeep": {
        private _issued = _from getVariable ["STB_Link_sentROE",[-1,[]]];
        if (_level == 2 && {(_issued select 0) == (_data select 0)}) then {
            _targets = (_near arrayIntersect _scope) arrayIntersect (_issued select 1);
        };
    };
    case "clearSignals": {_targets = _near};
};
if (_targets isEqualTo []) exitWith {};
{
    [_from,_group,_seq,_kind,_data,_label,_level,_x,_time,_origin] remoteExecCall ["STB_Link_fnc_receive",_x];
} forEach _targets;
