// ACE builds children for the specific order being viewed.
private _index = call STB_Link_orderIndex;
if (_index < 0) exitWith {[]};
private _receipt = (STB_Link_marks select _index) select 6;
if (isMultiplayer && {!(player in (((STB_Link_marks select _index) select 9) select 2))}) exitWith {[]};
_receipt params ["_serial","","_current"];
private _submit = {
    (_this select 2) params ["_serial","_answer"];
    private _index = call STB_Link_orderIndex;
    if (_index < 0 || {!(call STB_Link_active)} || {STB_Visr_mode == 0}) exitWith {};
    (STB_Link_marks select _index) params ["","","","_owner","_helmet","_goggles","_receipt"];
    if (_serial != (_receipt select 0) || {_owner != player} || {_helmet != headgear player} ||
        {_goggles != goggles player} || {_answer isEqualTo (_receipt select 2)}) exitWith {};
    if ([] call STB_Link_fnc_blocked) exitWith {};
    private _mark = STB_Link_marks select _index;
    private _issuer = _mark select 10;
    private _sent = 0;
    if (_issuer != player) then {
        _sent = ["reply",[_issuer,_mark select 11,_answer select 0],[[],"",[_issuer]]] call STB_Link_fnc_send;
    };
    if (_sent < 0) exitWith {
        STB_Link_notice = ["NO DIRECT LINK   /   REPLY NOT SENT",serverTime + 2,-1];
        call STB_Link_wake;
    };
    _receipt set [2,_answer];
    _receipt set [3,serverTime + 2];
    (_receipt select 6) set [5,_answer select 0];
    _receipt set [7,false];
    private _answers = _receipt select 4;
    private _row = _answers findIf {(_x select 0) == player};
    if (_row >= 0) then {(_answers select _row) set [1,_answer select 0]};
};
private _children = [];
{
    _x params ["_code","_title"];
    if (_x isEqualTo _current) then {_title = _title + "  [current]"};
    private _item = ["STB_Link_answer_" + _code,_title,"",_submit,{true},{},[_serial,_x]] call ace_interact_menu_fnc_createAction;
    _children pushBack [_item,[],player];
} forEach [
    ["ACK","Acknowledge","ACKNOWLEDGED"],
    ["WAIT","Stand By","STAND BY"],
    ["POS","In Position","IN POSITION"],
    ["DONE","Complete","COMPLETE"],
    ["UNABLE","Unable","UNABLE"]
];
_children
