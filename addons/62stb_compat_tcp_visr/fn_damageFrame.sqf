disableSerialization;
(_this select 0) params ["_unit","_helmet","_keys"];
private _groups = uiNamespace getVariable "STB_Visr_impact_groups";
if (!(call STB_Visr_fnc_damageReady) || {player != _unit} || {headgear _unit != _helmet}
    || {_keys findIf {
        private _ctrl = uiNamespace getVariable [_x,controlNull];
        isNull _ctrl || {_ctrl != (_groups select ([0,1,4] select (_keys find _x)))}
    } >= 0}) exitWith {call STB_Visr_fnc_damageStop};
private _now = CBA_missionTime;
{
    if (_x isNotEqualTo []) then {
        _x params ["_burstEnd","_end","_initial","_peak","_reconnect","_direction","_style","_start"];
        if (_now < _start) exitWith {};
        private _i = _forEachIndex;
        private _left = _end - _now;
        private _next = STB_Visr_impact_next select _i;
        // A role or layout change can replace the squad controls mid-outage.
        private _rebuilt = false;
        if (_i == 4) then {
            private _hud = uiNamespace getVariable ["STB_Visr_display",displayNull];
            if (!isNull _hud) then {
                private _caption = _hud getVariable ["STB_Visr_caption",controlNull];
                _rebuilt = !isNull _caption && {isNil {_caption getVariable "STB_Visr_impact_origin"}};
            };
        };
        if (_left > 0 && {_now < _next} && {!_rebuilt}) exitWith {};
        private _noise = _peak;
        private _shift = 0;
        private _strength = 0;
        private _until = _end - _reconnect;
        if (_now < _burstEnd) then {
            _until = _burstEnd min (_now + 0.028 + random ([0.04,0.10,0.065] select _style));
            _noise = [_peak * selectRandom [0.02,0.22,0.85,1],_initial] select (_next == _start);
            _shift = _direction * (0.72 + random 0.43);
            if (_next > _start) then {_shift = _shift * selectRandom [-1,-0.4,0.18,0.7]};
            _strength = [0.43 + random 0.57,1] select (_next == _start);
        };
        if (_now >= _burstEnd && {_left > _reconnect}) then {
            // Occasionally show one displaced frame before dropping out again.
            _until = _until min (_now + 0.15 + random 0.42);
            if (random 1 < ([0.28,0.12,0.4] select _style)) then {
                _noise = _peak * (0.12 + random 0.43);
                _shift = random 1.4 - 0.7;
                _strength = 0.2 + random 0.6;
                _until = _until min (_now + 0.035 + random 0.055);
            };
        };
        if (_left <= _reconnect) then {
            _until = _now + 0.038 + random 0.069;
            private _r = 0 max (_left / _reconnect);
            _noise = _peak * _r * selectRandom [0,0.1,0.8,1];
            _shift = _r * (random 1.6 - 0.8);
            _strength = _r * (0.25 + random 0.65);
        };
        _shift = _shift * ([1.12,0.28,0.64] select _style) * (missionNamespace getVariable ["STB_Visr_damageShift",1]);
        _strength = 1 min (_strength * ([0.42,0.68,1.4] select _style) * (missionNamespace getVariable ["STB_Visr_damageLines",1]));
        STB_Visr_impact_next set [_i,_until];
        STB_Visr_impact_noise set [_i,_noise];
        private _squad = _i == 4;
        private _rect = if (_squad) then {
            [_noise,_shift,_left <= 0] call STB_Visr_fnc_damageSquad
        } else {STB_Visr_impact_pos select _i};
        _rect params ["_px","_py","_w","_h"];
        private _dx = _shift * _w * ([-0.11,0.085,0.13,0.07,0] select _i) * _peak;
        private _visible = _w > 0 && {_h > 0};
        private _base = 0;
        if (!_squad) then {
            private _ctrl = _groups select _i;
            _base = STB_Visr_impact_base select _i;
            _visible = !isNull _ctrl && {_base < 1} && {ctrlShown _ctrl};
            if (!isNull _ctrl) then {
                _ctrl ctrlSetPosition [_px + _dx,_py,_w,_h];
                _ctrl ctrlSetFade (_base + (1 - _base) * _noise);
                _ctrl ctrlCommit 0;
            };
        };
        if (_i == 1 && {count _groups > 4}) then {
            private _stamina = _groups select 4;
            (STB_Visr_impact_pos select 4) params ["_sx","_sy","_sw","_sh"];
            private _fade = STB_Visr_impact_base select 4;
            _stamina ctrlSetPosition [_sx + _dx,_sy,_sw,_sh];
            _stamina ctrlSetFade (_fade + (1 - _fade) * _noise);
            _stamina ctrlCommit 0;
        };
        // Create fragments only for systems that actually need them.
        private _lines = (uiNamespace getVariable "STB_Visr_impact_strips") select _i;
        if (_visible && {_strength > 0} && {_lines isEqualTo []}) then {
            private _tcp = ctrlParent (_groups select 0);
            for "_n" from 1 to 16 do {
                _lines pushBack (_tcp ctrlCreate ["RscText",-1]);
            };
        };
        private _tear = random 0.74;
        private _color = STB_Visr_impact_color;
        if (_squad) then {
            private _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
            if (!isNull _display) then {_color = _display getVariable ["STB_Visr_palette",_color]};
        };
        _color params ["_red","_green","_blue","_alpha"];
        private _length = [0.12,0.21,0.36] select _style;
        {
            private _show = _visible && {_forEachIndex < 16 * _strength};
            _x ctrlShow _show;
            if (_show) then {
                private _y = _py + _h * ([_tear + random 0.24,random 0.98] select (_forEachIndex mod 3 == 0));
                private _len = _w * (0.012 + random _length);
                private _x0 = _px + _dx + random (_w - _len);
                _x ctrlSetPosition [_x0,_y,_len,pixelH * (1 + floor random 4)];
                _x ctrlSetBackgroundColor [_red,_green,_blue,_alpha * (0.22 + random 0.66) * _peak * (1 - _base)];
                _x ctrlCommit 0;
            };
        } forEach _lines;
        if (_left <= 0) then {STB_Visr_impact_tracks set [_i,[]]};
    };
} forEach STB_Visr_impact_tracks;
if (STB_Visr_impact_tracks findIf {_x isNotEqualTo []} < 0) then {call STB_Visr_fnc_damageStop};
