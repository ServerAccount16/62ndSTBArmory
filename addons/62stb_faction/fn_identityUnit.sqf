/* FF_62ND identity (Faction Forge): a soldier of this faction gets the face, voice and name of his class (FF_identity[]) and
   its insignia (FF_insignia), for every player (JIP too). A unit with  this setVariable ["FF_noIdentity", true]  in its init is left alone. */
params ["_u"];
if (!local _u || {!alive _u} || {_u getVariable ["FF_identityDone", false]} || {_u getVariable ["FF_noIdentity", false]}) exitWith {};
private _c = configOf _u;
private _id = getArray (_c >> "FF_identity");
private _ins = getText (_c >> "FF_insignia");
private _tex = getArray (_c >> "FF_textures");
if (count _id < 4 && {_ins == ""} && {count _tex < 2}) exitWith {};
// uniform textures a mod paints on by script (ranks...), saved from the Arsenal: only while he wears that uniform
if (count _tex >= 2 && {uniform _u == (_tex # 0)} && {!(_u getVariable ["FF_randomTex", false])}) then {
    {_x params ["_i", "_t"]; if (is3DEN) then {_u setObjectTexture [_i, _t]} else {_u setObjectTextureGlobal [_i, _t]}} forEach (_tex select [1]);
};
_u setVariable ["FF_identityDone", true];
if (count _id >= 4) then {
    _id params ["_face", "_spk", "_pitch", "_name"];
    if (is3DEN) then {
        if (_face != "") then {_u setFace _face};
        if (_spk != "") then {_u setSpeaker _spk};
        if (_name != "") then {_u setName _name};
    } else {
        [_u, _face, _spk, _pitch, "", _name] call BIS_fnc_setIdentity;
    };
};
if (_ins != "" && {isClass (configFile >> "CfgUnitInsignia" >> _ins)}) then {[_u, _ins] call BIS_fnc_setUnitInsignia};
