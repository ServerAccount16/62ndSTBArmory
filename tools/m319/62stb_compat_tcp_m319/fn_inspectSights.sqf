// Local test package only. Inspect the loaded model once per client session.
if (!hasInterface || {uiNamespace getVariable ["STB_M319_inspected", false]}) exitWith {};
private _model = getText (configFile >> "CfgWeapons" >> "TCP_launch_M319" >> "model");
private _probe = createSimpleObject [_model, [0, 0, -100], true];
if (isNull _probe) exitWith {diag_log format ["[STB M319] Could not load %1", _model]};
private _names = _probe selectionNames 1e15;
diag_log format ["[STB M319] %1 memory selections: %2", _model, _names];
{
    private _name = toLower _x;
    if (["eye", "look", "sight", "optic", "op_"] findIf {_name find _x >= 0} >= 0) then {
        diag_log format ["[STB M319] %1 %2", _name, _probe selectionPosition [_name, "Memory"]];
    };
} forEach _names;
deleteVehicle _probe;
uiNamespace setVariable ["STB_M319_inspected", true];
