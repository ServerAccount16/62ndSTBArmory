params [["_slow", false, [false]]];
private _unit = player;
if (isNull _unit || {!local _unit} || {!(lifeState _unit in ["HEALTHY", "INJURED"])}) exitWith {false};
if (!isNull objectParent _unit || {!(stance _unit in ["STAND", "CROUCH"])}) exitWith {
    systemChat "TACPAD test: stand or crouch on foot.";
    false
};
if (currentWeapon _unit != "") exitWith {
    systemChat "TACPAD test: holster or sling first. This clip is unarmed.";
    false
};

private _vest = toLower (vest _unit);
if (_vest find "tcp_v_m43d_" != 0 || {(_vest select [(count _vest) - 7]) != "_tacpad"}) exitWith {
    systemChat format ["TACPAD test: equip an M43D TACPAD vest variant. Current vest: %1", vest _unit];
    false
};
if !("tcp_tacpad" in ((assignedItems _unit) apply {toLower _x})) exitWith {
    systemChat "TACPAD test: assign TCP TACPAD in the GPS slot.";
    false
};
if (toLower (gestureState _unit) in ["stb_tacpadcheck", "stb_tacpadslow"]) exitWith {true};

private _action = ["STB_TacpadCheck", "STB_TacpadSlow"] select _slow;
_unit playActionNow _action;
[STB_TACPAD_fnc_screen, 0, [_unit, toLower _action, vest _unit, time + 0.5, objNull, -1, [], 0, 0]] call CBA_fnc_addPerFrameHandler;
[_unit, _action, [1.5, 4.5] select _slow] spawn {
    params ["_unit", "_action", "_delay"];
    sleep _delay;
    if (isNull _unit || {player != _unit}) exitWith {};
    private _state = gestureState _unit;
    diag_log format ["[STB TACPAD] requested=%1 actual=%2 vest=%3 stance=%4 view=%5", _action, _state, vest _unit, stance _unit, cameraView];
    if (toLower _state != toLower _action) then {
        systemChat format ["TACPAD test: gesture interrupted or unavailable (%1). See RPT.", _state];
    };
};
true
