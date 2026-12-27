// Only the server routes messages. Check the actual wearer again on arrival.
if (!hasInterface || {!isRemoteExecuted} || {remoteExecutedOwner != 2} || {isRemoteExecutedJIP} ||
    {isNil "STB_Link_tx"}) exitWith {};
if (count _this != 10) exitWith {};
params ["_from","_group","_seq","_kind","_data","_label","_level","_to","_time","_origin"];
if (_to != player || {group player != _group} || {abs (serverTime - _time) > 5} ||
    {!([_from,player,_origin,["RX",_kind,_seq]] call STB_Link_fnc_direct)} || {!(call STB_Link_active)} || {STB_Visr_mode == 0} ||
    {(call STB_Link_fnc_faults) select 2} || {_seq <= (_from getVariable ["STB_Link_received",0])}) exitWith {};
_from setVariable ["STB_Link_received",_seq];
private _index = call STB_Link_orderIndex;
private _order = if (_index >= 0) then {STB_Link_marks select _index} else {[]};
private _matches = {
    _index >= 0 && {(_order select 10) == _from} && {(_order select 11) == _this}
};
private _target = [[_from,_group,""],_label,[player]];
switch (_kind) do {
    case "signal";
    case "order": {
        _data params ["_name","_point","_facing","_expiry","_stage","_id","_tag"];
        if (serverTime >= _expiry) exitWith {};
        // A team order cannot replace a squad leader's own active command.
        if (_kind == "order" && {_level == 1} && {_index >= 0} && {(_order select 10) != _from} &&
            {((call STB_Link_fnc_authority) select 0) == 2}) exitWith {};
        private _catalog = call STB_Link_fnc_catalog;
        private _i = _catalog findIf {(_x select 0) == _name};
        if (_i < 0) exitWith {};
        (_catalog select _i) params ["","_seconds","_slot"];
        private _icon = format ["\z\62stb\addons\62stb_visr_command\ui\%1.paa",toLower ((_name splitString " ") joinString "")];
        // On-me requests become a position snapshot, never a live tracking feed.
        private _spec = [_name,_seconds,_icon,_slot,false];
        if (_stage != "") then {_expiry = _time + 25};
        [_spec,_point,_facing,false,[],[_from,_id,_tag,_stage,_expiry,_target]] call STB_Link_fnc_place;
        diag_log format ["62nd VISR DIRECT | DISPLAY %1 #%2 | %3 from %4",_kind,_seq,_name,netId _from];
    };
    case "reply": {
        _data params ["_issuer","_id","_code"];
        if (_index < 0 || {_issuer != player} || {(_order select 10) != player} || {(_order select 11) != _id}) exitWith {};
        private _answers = (_order select 6) select 4;
        private _i = _answers findIf {(_x select 0) == _from};
        if (_i < 0) exitWith {};
        private _row = _answers select _i;
        if (_code != "PENDING" || {(_row select 1) == "UNKNOWN"}) then {_row set [1,_code]};
    };
    case "renew": {
        if ((_data select 0) call _matches && {(_order select 12) != ""}) then {
            _order set [2,(_order select 2) max (_time + 25)];
            if (STB_Link_timer isNotEqualTo [] && {(STB_Link_timer select 8) == _from} && {(STB_Link_timer select 1) != ""}) then {
                STB_Link_timer set [5,_time + 25];
            };
        };
    };
    case "close": {
        if ((_data select 0) call _matches) then {
            [["order"],_data select 1] call STB_Link_fnc_clear;
        };
    };
    case "clearSignals": {
        private _owned = STB_Link_marks select {(_x select 10) == _from && {((_x select 0) select 3) != "order"}};
        [_owned apply {(_x select 0) select 3}] call STB_Link_fnc_clear;
    };
    case "roe": {
        _data params ["_code","_name"];
        [_from,_code,_name,_seq] call STB_Link_fnc_roe;
    };
    case "roeKeep": {
        if (STB_Link_roe isNotEqualTo [] && {(STB_Link_roe select 4) == _from} &&
            {(STB_Link_roe select 5) == (_data select 0)}) then {
            STB_Link_roe set [6,_time + 12];
        };
    };
    case "timer": {
        _data params ["_deadline","_linked"];
        if (_deadline <= serverTime || {call STB_Link_running} || {_linked >= 0 && {!(_linked call _matches)}}) exitWith {};
        private _title = "";
        private _expiry = 0;
        if (_linked >= 0) then {
            _title = toUpper ((_order select 0) select 0);
            _expiry = _order select 2;
            _order set [2,_expiry max (_deadline + 3)];
            _target = _order select 9;
        };
        STB_Link_timer = [_deadline,_title,player,headgear player,goggles player,_expiry,false,_target,_from,_seq];
        call STB_Link_wake;
    };
    case "abort": {
        if (STB_Link_timer isNotEqualTo [] && {(STB_Link_timer select 8) == _from} &&
            {(STB_Link_timer select 9) == (_data select 0)}) then {[0] call STB_Link_fnc_countdown};
    };
};
