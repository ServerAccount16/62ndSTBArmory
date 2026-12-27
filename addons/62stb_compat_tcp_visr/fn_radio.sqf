/* TRE 1.1.1.4 creates the talker control only after its reception, mute and
   language checks. A keyed mic alone is never evidence of reception. */
disableSerialization;
private _box = uiNamespace getVariable ["tre_sys_core_talkerControl",controlNull];
private _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
private _controls = if (isNull _display) then {[]} else {_display getVariable ["STB_Visr_liveControls",[]]};
private _allow = missionNamespace getVariable ["tre_sys_core_allowTalkers",false];
private _show = missionNamespace getVariable ["tre_sys_core_showTalkers",false];
private _keyed = missionNamespace getVariable ["tre_sys_core_keyedMicRadios",[]];
private _hide = false;
private _slots = [];
private _length = 0;
private _lines = [];
if (_allow && {_show} && {!isNull _box} && {_controls isNotEqualTo []}) then {
    private _text = ctrlText _box;
    _length = count _text;
    _lines = (_text regexReplace ["<br\s*\x2f?>",toString [10]]) splitString (toString [10,13]);
    private _players = allPlayers;
    private _spaces = toString [32,9,160];
    private _names = _players apply {(name _x splitString _spaces) joinString " "};
    private _sources = [];
    {
        // TRE prints model, CH, numeric channel and name. Structured text can
        // collapse the padding and names can themselves contain spaces.
        private _words = _x splitString _spaces;
        private _ch = _words find "CH";
        private _unit = objNull;
        if (_ch > 0 && {count _words > _ch + 2}) then {
            private _name = (_words select [_ch + 2]) joinString " ";
            private _idx = _names find _name;
            if (_idx >= 0 && {{_x isEqualTo _name} count _names == 1}) then {
                _unit = _players select _idx;
            };
        };
        _sources pushBack _unit;
    } forEach _lines;
    // Some structured controls return no text. Only resolve a single source
    // when TRE has created its filtered box and exactly one mic is active.
    if (_length == 0 && {count _keyed == 1}) then {
        _sources = [_keyed select 0];
    };
    _hide = _sources isNotEqualTo [];
    {
        private _unit = _x;
        private _index = -1;
        if (!isNull _unit && {_unit != player} && {alive _unit} && {group _unit == group player}) then {
            _index = _controls findIf {
                private _slot = _x select 0;
                STB_Visr_currentOrder param [_slot,objNull] == _unit &&
                {((_x select 6) getVariable ["STB_Visr_unit",objNull]) == _unit}
            };
        };
        if (_index < 0) then {_hide = false} else {
            _slots pushBackUnique (((_controls select _index) select 0) + 1);
        };
    } forEach _sources;
};
{
    private _lit = _x select 6;
    private _on = ((_x select 0) + 1) in _slots;
    if (_on != (_lit getVariable ["STB_Visr_lit",false])) then {
        _lit setVariable ["STB_Visr_lit",_on];
        {
            _x ctrlSetFade ([1,0] select _on);
            _x ctrlCommit ([0.30,0.18] select _on);
        } forEach (_x select 7);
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
// Bounded client diagnostics. No names, radio IDs or frequencies.
if ((missionNamespace getVariable ["STB_Visr_radioLogs",0]) < 60) then {
    private _state = [_allow,_show,count _controls,count _keyed,!isNull _box,_length,count _lines,_slots,_hide];
    if (_state isNotEqualTo (missionNamespace getVariable ["STB_Visr_radioState",[]])) then {
        STB_Visr_radioState = _state;
        STB_Visr_radioLogs = (missionNamespace getVariable ["STB_Visr_radioLogs",0]) + 1;
        diag_log format ["62nd VISR TRE: allow/show/seats/keyed/box/chars/lines/litSlots/hide = %1",_state];
    };
};
