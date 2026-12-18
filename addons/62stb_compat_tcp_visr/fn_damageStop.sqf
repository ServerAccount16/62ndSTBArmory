if (isNil "STB_Visr_impact_frame") exitWith {};
disableSerialization;
[STB_Visr_impact_frame] call CBA_fnc_removePerFrameHandler;
[0,0,true] call STB_Visr_fnc_damageSquad;
{
    private _track = [0,1,2,3,1] select _forEachIndex;
    if (!isNull _x && {(STB_Visr_impact_tracks select _track) isNotEqualTo []}) then {
        _x ctrlSetFade (STB_Visr_impact_base select _forEachIndex);
        _x ctrlSetPosition (STB_Visr_impact_pos select _forEachIndex);
        _x ctrlCommit 0;
    };
} forEach (uiNamespace getVariable "STB_Visr_impact_groups");
uiNamespace setVariable ["STB_Visr_impact_groups",nil];
{{if (!isNull _x) then {ctrlDelete _x}} forEach _x} forEach (uiNamespace getVariable "STB_Visr_impact_strips");
uiNamespace setVariable ["STB_Visr_impact_strips",nil];
STB_Visr_impact_frame = nil;
STB_Visr_impact_tracks = [];
