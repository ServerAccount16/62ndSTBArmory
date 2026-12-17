disableSerialization;
private _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
if (isNull _display || {STB_Visr_mode == 6}) exitWith {};
private _open = (_display getVariable ["STB_Visr_namesUntil",0]) > 0;
_display setVariable ["STB_Visr_namesUntil",if (_open) then {0} else {diag_tickTime + 6}];
{
    {
        _x ctrlSetFade ([0,1] select _open);
        _x ctrlCommit 0.25;
    } forEach _x;
} forEach (_display getVariable ["STB_Visr_names",[]]);
