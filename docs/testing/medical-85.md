# Corpsman display after treatment

[Trello #85](https://trello.com/c/C4Vviqyu) · Installed KAT 3.3.0.79 · The report concerns the treated patient's injury list or torso icon. The SQF probe passed an isolated HEMTT 1.24.0 check. Multiplayer reproduction is pending.

## Biofoam-PTX finding

The December 26 RPT shows UNSC Infirmary 1.7.5.20. Its installed `unsci_kam_compat.pbo` registers the Biofoam-PTX success callback in `config.cpp`. In `functions/fnc_biofoamPTX.sqf:27` the callback sends a CBA target event to the patient owner. In `functions/fnc_biofoamPTXLocal.sqf:22-23` both `kat_breathing_deepPenetratingInjury` and `kat_breathing_pneumothorax` are cleared without the public argument to setVariable. KAT's own `fnc_treatmentAdvanced_chestSealLocal.sqf:28-29` broadcasts both changes.

This predicts a cleared injury for the patient and stale values for a remote Corpsman. The Biofoam eligibility check also reads both values. The [Armory handler](../../addons/62stb_compat_unsci_kat/XEH_postInit.sqf) listens on the patient owner and broadcasts both cleared values on the next frame only if the patient is still local and both values are explicitly clear. It leaves advanced injuries and the cosmetic Biofoam marker alone.

## What the displays mean

* **Quick View** shows the last chest inspection. KAT's `fnc_inspectChest.sqf` replaces the inspection log when the exam runs. The chest seal and advanced treatments do not refresh that result. Repeat Inspect Chest to compare.
* **Injury list** rebuilds from the selected patient's variables on each menu update. KAT's `fnc_gui_updateInjuryListPart.sqf` creates fresh torso entries and `fnc_gui_updateInjuryListWounds.sqf` appends them. Visibility depends on mission settings.
* **Torso icon** follows the numeric pneumothorax value. With always-visible pneumothorax disabled, a deep penetrating injury can also keep the icon visible. The icon alone cannot confirm that an advanced condition has cleared.
* **Activity log** records item use before the patient receives the CBA treatment event. The chest seal clears the numeric value and deep injury. KAT's tension and hemo treatment handlers each clear their own flag only with an active seal. In this version, using the advanced action first and then sealing can leave the advanced flag set.

## Two-player test

In a private test mission run this locally on both clients once before opening ACE. It samples for three minutes, logging changes to the local RPT. It reads medical state without altering it. Keep the casualty's own ACE menu open on the torso when possible. The first state in each line always describes the local player.

```sqf
[] spawn {
    disableSerialization;
    private _state = {
        params ["_unit"];
        [netId _unit, local _unit,
            _unit getVariable ["kat_breathing_pneumothorax", 0],
            _unit getVariable ["kat_breathing_deepPenetratingInjury", false],
            _unit getVariable ["kat_breathing_tensionpneumothorax", false],
            _unit getVariable ["kat_breathing_hemopneumothorax", false],
            _unit getVariable ["kat_breathing_activeChestSeal", false]]
    };
    private _rows = {
        params ["_ctrl"];
        private _result = [];
        for "_i" from 0 to ((lbSize _ctrl) - 1) do {
            _result pushBack (_ctrl lbText _i);
        };
        _result
    };
    private _end = diag_tickTime + 180;
    private _last = "";
    while {diag_tickTime < _end} do {
        private _d = uiNamespace getVariable ["ace_medical_gui_menuDisplay", displayNull];
        private _target = missionNamespace getVariable ["ace_medical_gui_target", objNull];
        private _sample = [[player] call _state];
        if (!isNull _d && {!isNull _target}) then {
            private _icon = (_d displayCtrl 6000) controlsGroupCtrl 70122;
            _sample append [[_target] call _state,
                missionNamespace getVariable ["ace_medical_gui_selectedBodyPart", -1],
                if (isNull _icon) then {"missing"} else {ctrlShown _icon},
                [_d displayCtrl 1410] call _rows, [_d displayCtrl 1430] call _rows];
        };
        private _line = str _sample;
        if (_line != _last) then {
            diag_log format ["[STB85] %1 %2", serverTime, _line];
            _last = _line;
        };
        uiSleep 0.5;
    };
};
```

1. Use two separately owned players. Start with simple pneumothorax above zero and deep injury true on both clients. Apply **Biofoam-PTX** alone. Compare both screens and logs before any further treatment. With the rebuilt Armory on both clients and server, expect zero and false on both screens after replication. The torso injury icon and ordinary pneumothorax row should disappear without reopening the menu. The unpatched behavior predicts stale values on the Corpsman.
2. Switch the Corpsman to self, a healthy third unit if available, then back to the casualty. Note which screen retains the finding.
3. Repeat on a fresh identical case using only KAT's chest seal as a control. Both clients should see zero and false. Self-treatment alone cannot expose a remote replication defect.

Compare lines marked `[STB85]` by server time. Each state lists network ID, locality, numeric pneumothorax, deep injury, tension, hemo and seal. Remaining fields show target state, selection (1 means torso), icon, injury rows and Quick View.

* Same patient ID, persistently different state across clients suggests a replication issue.
* Same cleared state with only an old Quick View entry suggests inspection history. A persistent live injury row or icon with cleared inputs points to UI handling.
* Matching residual flags on both clients point to treatment state. Check the order and type of actions before investigating display code.
