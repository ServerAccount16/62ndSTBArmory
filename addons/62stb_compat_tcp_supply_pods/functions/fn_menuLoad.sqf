// Run the installed OPTRE implementation, then adjust only successfully loaded pods.
private _result = _this call compile preprocessFileLineNumbers "\OPTRE_FunctionsLibrary\Functions\PelicanMagLiftSystem\fn_PelicanLoadSupplyPodsMenuLoad.sqf";
if (!isNil "_result" && {_result isEqualTo true}) then {
    private _pods = OPTRE_PelicanLoadSupplyPods_Menu_PelicanObject getVariable ["OPTRE_Pelican_AttachedToVehiclesEffect", []];
    _pods call STB_fnc_offsetAttachedPods;
};
if (isNil "_result") exitWith {nil};
_result
