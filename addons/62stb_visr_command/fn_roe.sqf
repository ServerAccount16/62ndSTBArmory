// Tie the advisory to the current wearer and TCP display. A renewal only
// extends an existing matching badge. It never replays the expanded cue.
disableSerialization;
private _bar = uiNamespace getVariable ["TCP_VISR_HEALTHBAR_CTRLGROUP",controlNull];
if (_this isNotEqualTo []) exitWith {
    _this params ["_issuer","_code","_name","_id"];
    STB_Link_roe = [];
    if (_code != "") then {
        private _until = serverTime + ([12,4] select (_issuer == player));
        STB_Link_roe = [_code,_name,serverTime + 3,group player,_issuer,_id,_until,player,headgear player,goggles player];
        uiNamespace setVariable ["STB_Link_roeBar",_bar];
        call STB_Link_wake;
    };
};
STB_Link_roe params ["","","","_group","_issuer","_id","_until","_wearer","_helmet","_glasses"];
private _original = uiNamespace getVariable ["STB_Link_roeBar",controlNull];
if (_wearer != player || {_group != group player} || {_helmet != headgear player} || {_glasses != goggles player} ||
    {!(call STB_Link_active)} || {STB_Visr_mode == 0} || {_original != _bar} ||
    {isNull _issuer} || {!alive _issuer} || {group _issuer != _group}) exitWith {STB_Link_roe = []};
if (_issuer != player) exitWith {
    if (serverTime >= _until || {!([player,_issuer] call STB_Link_fnc_direct)}) then {STB_Link_roe = []};
};
if (serverTime < _until) exitWith {};
if (((call STB_Link_fnc_authority) select 0) != 2) exitWith {STB_Link_roe = []};
STB_Link_roe set [6,serverTime + 4];
if (_id >= 0) then {
    ["roeKeep",[_id],[[player,_group,"squad"],"Squad",units _group]] call STB_Link_fnc_send;
};
