// UNSCI 1.7.5.20 clears these on the patient owner without broadcasting.
// AI patients can belong to a server or headless client.
["unsci_kam_compat_biofoamPTXLocal", {
    params ["_medic", "_patient"];
    if (isNull _patient || {!local _patient}) exitWith {};

    // Let UNSCI finish regardless of handler order. Only publish a confirmed
    // clearance, never overwrite a new injury or act after ownership changes.
    [{
        params ["_patient"];
        if (isNull _patient || {!local _patient}) exitWith {};
        if (_patient getVariable ["kat_breathing_deepPenetratingInjury", true]) exitWith {};
        if ((_patient getVariable ["kat_breathing_pneumothorax", -1]) isNotEqualTo 0) exitWith {};

        _patient setVariable ["kat_breathing_deepPenetratingInjury", false, true];
        _patient setVariable ["kat_breathing_pneumothorax", 0, true];
    }, [_patient]] call CBA_fnc_execNextFrame;
}] call CBA_fnc_addEventHandler;
