// Preserve Foundries' six slots, collision handling, cargo list, and unload behavior.
// Its menu calls Splits_fnc_PelicanLoadSupplyPodsMenuLoad, not the OPTRE equivalent.
private _result = _this call compile preprocessFileLineNumbers "\Foundries\Splits_FunctionsLibrary\Functions\PelicanMagLiftSystem\fn_PelicanLoadSupplyPodsMenuLoad.sqf";
if (!isNil "_result" && {_result isEqualTo true}) then {
    private _pods = Splits_PelicanLoadSupplyPods_Menu_PelicanObject getVariable ["Splits_Pelican_AttachedToVehiclesEffect", []];
    _pods call STB_fnc_offsetAttachedPods;
};
if (isNil "_result") exitWith {nil};
_result
