if (!hasInterface) exitWith {};

[
    "62nd STB - TACPAD", "STB_TacpadCheck",
    ["Check wrist", "Play the unarmed TACPAD gesture while standing or crouching."],
    { [false] call STB_TACPAD_fnc_check },
    "",
    [20, [true, true, false]], // Ctrl + Shift + T
    false
] call CBA_fnc_addKeybind;

[
    "62nd STB - TACPAD", "STB_TacpadSlow",
    ["Inspect wrist slowly", "Nine-second check for screen alignment."],
    { [true] call STB_TACPAD_fnc_check },
    "",
    [20, [false, true, true]], // Ctrl + Alt + T
    false
] call CBA_fnc_addKeybind;

[
    "62nd STB - TACPAD", "STB_TacpadLayer",
    ["Cycle TACPAD attachment", "Compare three frame heights, bare raised map and outward hinge test."],
    {
        STB_TACPAD_mode = ((missionNamespace getVariable ["STB_TACPAD_mode",0]) + 1) mod 5;
        systemChat (["TACPAD 1/5: mounted", "TACPAD 2/5: low", "TACPAD 3/5: high", "TACPAD 4/5: bare reference", "TACPAD 5/5: outward hinge"] select STB_TACPAD_mode);
        true
    },
    "",
    [21, [true, true, false]], // Ctrl + Shift + Y
    false
] call CBA_fnc_addKeybind;
