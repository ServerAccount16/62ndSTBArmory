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
    ["Compare TACPAD tracking", "Compare responsive tracking with the previous speed limits."],
    {
        STB_TACPAD_legacy = !(missionNamespace getVariable ["STB_TACPAD_legacy", false]);
        systemChat (["TACPAD: responsive tracking", "TACPAD: Fit 7 tracking"] select STB_TACPAD_legacy);
        true
    },
    "",
    [21, [true, true, false]], // Ctrl + Shift + Y
    false
] call CBA_fnc_addKeybind;
