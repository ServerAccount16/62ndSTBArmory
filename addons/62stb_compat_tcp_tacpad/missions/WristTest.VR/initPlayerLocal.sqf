// Only this disposable VR scenario sets a loadout or changes perspective.
params ["_unit"];
_unit setUnitLoadout [
    [], [], [],
    ["TCP_U_B_CBUU_TacShirt_Full_Gloves_Urban_SlimSleeve", []],
    ["TCP_V_M43D_ODST_4_Black_TACPAD", []],
    [], "", "", [],
    ["ItemMap", "TCP_TACPAD", "", "ItemCompass", "", ""]
];
_unit switchCamera "INTERNAL";
_unit addAction ["Check TACPAD (3 seconds)", { [false] call STB_TACPAD_fnc_check }, nil, 4, false, true];
_unit addAction ["Check TACPAD slowly (9 seconds)", { [true] call STB_TACPAD_fnc_check }, nil, 3, false, true];
systemChat "TACPAD test: Ctrl+Alt+T for slow inspection. Ctrl+Shift+Y cycles three frame heights and two bare maps.";
systemChat format ["TCP vest: %1", vest _unit];
