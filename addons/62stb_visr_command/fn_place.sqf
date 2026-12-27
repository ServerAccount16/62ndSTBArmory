// Ground reports store ASL points, air reports a direction, on-me cues the issuer.
params ["_spec","_point",["_facing",-1],["_fromPlan",false],["_ref",[]],["_remote",[]]];
_spec params ["","_seconds","","_slot"];
private _inbound = _remote isNotEqualTo [];
private _issuer = player;
private _id = -1;
private _tag = [player,STB_Visr_callsign] call STB_Visr_fnc_tag;
private _stage = "";
if (_fromPlan) then {_stage = format ["%1/%2",STB_Link_stage,count STB_Link_plan]};
private _expires = [serverTime + _seconds,1e10] select _fromPlan;
private _target = [];
if (_inbound) then {
    _issuer = _remote select 0;
    _id = _remote select 1;
    _tag = _remote select 2;
    _stage = _remote select 3;
    _expires = _remote select 4;
    if (_slot == "order") then {_target = _remote select 5};
} else {
    if (_slot == "order") then {_target = [_ref,true] call STB_Link_fnc_audience};
};
if (_slot == "order" && {_target isEqualTo []}) exitWith {};
// A queued designation carries the draft revision in its sixth field.
if (count _spec > 5) exitWith {
    ["append",_spec select 5,[_spec select [0,5],_point,_facing,0,_ref,_target select 1]] call STB_Link_fnc_sequence;
};
if (_slot == "order" && {!_fromPlan} && {STB_Link_stage > 0}) then {call STB_Link_resetPlan};
private _replace = [_slot];
// Area Clear only supersedes nearby ground contacts. Hazard reports persist.
private _ground = ["contact","infantry","vehicle"];
if (_slot == "clear" || {_slot in _ground}) then {
    private _opposite = [["clear"],_ground] select (_slot == "clear");
    {
        private _other = (_x select 0) select 3;
        if (_other in _opposite && {(_x select 1) vectorDistance _point <= 25}) then {
            _replace pushBackUnique _other;
        };
    } forEach STB_Link_marks;
};
private _advancing = _fromPlan && {STB_Link_stage > 1};
[_replace,["REPLACED","COMPLETED"] select _advancing] call STB_Link_fnc_clear;
private _receipt = [];
if (_slot == "order") then {
    STB_Link_orderSerial = STB_Link_orderSerial + 1;
    if (!_inbound) then {_id = STB_Link_orderSerial};
    if (_tag == "") then {_tag = "VISR"};
    // Local serial protects ACE callbacks. The issuer's ID matches network replies.
    // Freeze the issued audience. Unverified remote delivery stays unknown.
    private _answers = (_target select 2) apply {[_x,["UNKNOWN","PENDING"] select (_x == player)]};
    // Share the active text row with the receipt. Archived rows retain no units or controls.
    private _name = toUpper (_spec select 0);
    if (_stage != "") then {_name = _stage + "  " + _name};
    private _stamp = [dayTime * 3600,"HH:MM:SS"] call BIS_fnc_secondsToString;
    private _entry = [_stamp,_tag,_name,toUpper (_target select 1),"ACTIVE","-"];
    private _history = call STB_Link_history;
    _history insert [0,[_entry]];
    if (count _history > 5) then {_history resize 5};
    player setVariable ["STB_Link_history",[group player,_history]];
    _receipt = [STB_Link_orderSerial,_tag,[],serverTime + 3,_answers,"",_entry,false];
};
STB_Link_marks pushBack [_spec,_point,_expires,player,headgear player,goggles player,_receipt,_facing,-1,_target,_issuer,_id,_stage,group player,serverTime];
call STB_Link_watchMarks;
if (_inbound) exitWith {
    if (_slot == "order") then {
        ["reply",[_issuer,_id,"PENDING"],[[], "",[_issuer]]] call STB_Link_fnc_send;
    };
};
private _position = if (_spec select 4) then {getPosASL player} else {_point};
private _kind = ["signal","order"] select (_slot == "order");
[_kind,[_spec select 0,_position,_facing,_expires,_stage,_id,_tag],_target] call STB_Link_fnc_send;
