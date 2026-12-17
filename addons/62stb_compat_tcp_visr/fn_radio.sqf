/* TRE 1.1.1.4 builds this local list after signal, mute and language checks.
   The remote speaking event fires before these checks and includes other nets. */
disableSerialization;
private _box = uiNamespace getVariable ["tre_sys_core_talkerControl",controlNull];
private _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
private _controls = if (isNull _display) then {[]} else {_display getVariable ["STB_Visr_liveControls",[]]};
private _hide = false;
private _heard = [];
if (!isNull _box && {_controls isNotEqualTo []} &&
    {missionNamespace getVariable ["tre_sys_core_allowTalkers",false]} &&
    {missionNamespace getVariable ["tre_sys_core_showTalkers",false]}) then {
    // TRE formats each line as "<model>  CH <channel>   <full name>".
    // Fail open for unknown formats, duplicate names and mixed groups.
    private _lines = ((ctrlText _box) regexReplace ["<br\s*\x2f?>",toString [10]]) splitString (toString [10,13]);
    _hide = _lines isNotEqualTo [];
    private _players = allPlayers;
    private _playerNames = _players apply {name _x};
    {
        private _ch = _x find "  CH ";
        private _tail = _x select [_ch + 5];
        private _sep = _tail find "   ";
        private _matched = false;
        if (_ch > 0 && {_sep > 0}) then {
            private _name = _tail select [_sep + 3];
            private _index = _playerNames find _name;
            if (_index >= 0 && {{_x isEqualTo _name} count _playerNames == 1}) then {
                private _unit = _players select _index;
                if (_unit != player && {alive _unit} && {group _unit == group player} &&
                    {(_controls findIf {
                        private _slot = _x select 0;
                        STB_Visr_currentOrder param [_slot,objNull] == _unit &&
                        {((_x select 6) getVariable ["STB_Visr_unit",objNull]) == _unit}
                    }) >= 0}) then {
                    _heard pushBackUnique _unit;
                    _matched = true;
                };
            };
        };
        if (!_matched) then {_hide = false};
    } forEach _lines;
};
{
    private _lit = _x select 6;
    private _on = (_lit getVariable ["STB_Visr_unit",objNull]) in _heard;
    if (_on != (_lit getVariable ["STB_Visr_lit",false])) then {
        _lit setVariable ["STB_Visr_lit",_on];
        _lit ctrlSetFade ([1,0] select _on);
        _lit ctrlCommit ([0.30,0.18] select _on);
    };
} forEach _controls;
// Only restore a box we hid ourselves. TRE owns its creation and deletion.
if (!isNull _box) then {
    if (_hide && {ctrlShown _box}) then {
        _box setVariable ["STB_Visr_hidden",true];
        _box ctrlShow false;
    };
    if (!_hide && {_box getVariable ["STB_Visr_hidden",false]}) then {
        _box ctrlShow true;
        _box setVariable ["STB_Visr_hidden",false];
    };
};
