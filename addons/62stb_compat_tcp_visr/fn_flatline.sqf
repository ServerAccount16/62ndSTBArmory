// Local EntityKilled only. A missing report, zero pulse or vacated seat never triggers this.
disableSerialization;
params ["_unit"];
if (STB_Visr_offline || {isNull _unit} || {!(_unit isKindOf "CAManBase")} || {_unit == player}
    || {!STB_Visr_flatlineEnabled} || {STB_Visr_mode == 0} || {!alive player}
    || {!STB_Visr_wasActive} || {!(player getVariable ["TCP_VISR_ACTIVE",false])}
    || {player getVariable ["ACE_isUnconscious",false]} || {lifeState player == "INCAPACITATED"}
    || {visibleMap && {!(missionNamespace getVariable ["TCP_VISR_SHOWINMAP",false])}}) exitWith {};

// Arma can detach a casualty before the event. Use the last live group only for detached units.
private _group = group player;
private _snapshot = missionNamespace getVariable ["STB_Visr_lastGroup",[]];
if (isNull _group || {_snapshot isEqualTo []} || {_snapshot select 0 != player}
    || {_snapshot select 1 != _group}) exitWith {};
private _index = (_snapshot select 3) find _unit;
if (group _unit != _group && {!(isNull group _unit && {_index >= 0})}) exitWith {};
private _label = if (_index >= 0) then {STB_Visr_memberNames select _index} else {name _unit};
private _slot = STB_Visr_currentOrder find _unit;
private _roster = uiNamespace getVariable ["STB_Visr_display",displayNull];
if (_slot >= 0 && {!isNull _roster}) then {
    private _rows = _roster getVariable ["STB_Visr_rows",[]];
    if (_slot < count _rows) then {
        private _tag = (_rows select _slot) select 0;
        if (_tag != "") then {_label = _tag + "   " + _label};
    };
};

// Coalesce burst casualties without losing names or layering tones.
private _now = diag_tickTime;
private _names = [];
private _tone = -10;
if (STB_Visr_flatlineState isNotEqualTo []) then {
    STB_Visr_flatlineState params ["_wearer","_squad","_last","_previous","_played"];
    if (_wearer == player && {_squad == _group} && {_now - _last < 2.5}) then {
        _names = _previous;
        _tone = _played;
    };
};
_names pushBack _label;
if (_now - _tone >= 1 && {STB_Visr_flatlineVolume > 0}) then {
    playSoundUI ["\z\62stb\addons\62stb_compat_tcp_visr\ui\flatline.ogg",STB_Visr_flatlineVolume,1];
    _tone = _now;
};
STB_Visr_flatlineState = [player,_group,_now,_names,_tone];
STB_Visr_flatlineLayer cutRsc ["STB_VisrFlatline","PLAIN",0,true];
private _display = uiNamespace getVariable ["STB_Visr_flatlineDisplay",displayNull];
if (isNull _display) exitWith {};
private _sy = (safeZoneH / 1080) * STB_Visr_scale;
private _bottom = safeZoneY + safeZoneH - (95 - STB_Visr_offset) * safeZoneH / 1080 - 204 * _sy;
private _color = (STB_Visr_down select [0,3]) + [profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]];
private _lines = _names;
if (count _names > 3) then {
    _lines = [format ["+%1",count _names - 2]] + (_names select [count _names - 2,2]);
};
{
    private _ctrl = _display ctrlCreate ["STB_VisrLabel",-1];
    _ctrl ctrlSetPosition [safeZoneX,_bottom - (count _lines - _forEachIndex)*27*_sy,safeZoneW,27*_sy];
    _ctrl ctrlSetFontHeight (21*_sy);
    _ctrl ctrlSetText ("KIA    " + _x);
    _ctrl ctrlSetTextColor _color;
    _ctrl ctrlCommit 0;
} forEach _lines;
