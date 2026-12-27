// Local planning only. Resolve once per frame for ACE's menu traversal.
// Never derive authority from the user's display mode or radio inventory.
private _group = group player;
private _key = [diag_frameNo,player,_group];
if (_key isEqualTo STB_Link_authorityKey) exitWith {STB_Link_authority};
STB_Link_authorityKey = _key;
STB_Link_authority = [player] call STB_Link_fnc_scope;
STB_Link_authority
