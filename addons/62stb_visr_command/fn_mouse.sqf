disableSerialization;
params ["_event","_pressed"];
_event params ["_display","_button","_mx","_my"];
if !(_button in [0,1]) exitWith {false};
private _buttons = _display getVariable "buttons";
if (_pressed) then {
    _buttons pushBackUnique _button;
    // A second click during the release guard is absorbed. Right always vetoes.
    if (_button == 1) then {
        _display setVariable ["choice","cancel"];
    } else {
        (call STB_Link_fnc_faults) params ["_targeting","","_comms"];
        if (!_targeting && {!_comms} && {(_display getVariable "choice") == ""} && {diag_tickTime >= (_display getVariable "ready")}) then {
            if ((_display getVariable "anchor") isNotEqualTo []) then {
                private _bearing = [[_mx,_my],(_display getVariable "widgets") select 3] call STB_Link_fnc_facing;
                if (_bearing >= 0) then {
                    _display setVariable ["bearing",_bearing];
                    _display setVariable ["choice","confirm"];
                };
            } else {
                private _point = [[_mx,_my],_display getVariable "order"] call STB_Link_fnc_target;
                if (_point isNotEqualTo []) then {
                    _display setVariable ["point",_point];
                    _display setVariable ["choice",["confirm","anchor"] select (_display getVariable "directional")];
                };
            };
        };
    };
} else {
    _buttons = _buttons - [_button];
    _display setVariable ["release",diag_tickTime + 0.15];
};
_display setVariable ["buttons",_buttons];
true
