// OPTRE returns the attached objects after configuring the flight and drop waypoints.
private _result = _this call compile preprocessFileLineNumbers "\OPTRE_FunctionsLibrary\Functions\CombatSupport\Fn_CS_PelicanDropSupplys.sqf";
if (isNil "_result") exitWith {nil};
if (_result isEqualType []) then {
    _result call STB_fnc_offsetAttachedPods;
};
_result
