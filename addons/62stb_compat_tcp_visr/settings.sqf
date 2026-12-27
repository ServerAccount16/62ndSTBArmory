private _category = "62nd STB - VISR";
["STB_Visr_flatlineEnabled","CHECKBOX",["Squad flatline","Show a brief KIA alert and play a tone on confirmed squadmate death, including AI."],_category,true,2] call CBA_fnc_addSetting;
["STB_Visr_flatlineVolume","SLIDER",["Flatline volume","Set to zero to keep only the KIA notice."],_category,[0,1,0.25,2],2] call CBA_fnc_addSetting;
["STB_Visr_bootEnabled","CHECKBOX",["Boot sequence","Play the first time you enable VISR after putting on your helmet. Press again to cancel."],_category,true,2] call CBA_fnc_addSetting;
["STB_Visr_shutdownEnabled","CHECKBOX",["Shutdown effect","Briefly sweep the lower rim inward when switching VISR off manually."],_category,true,2] call CBA_fnc_addSetting;
["STB_Visr_powerVolume","SLIDER",["Power tone volume","Every manual activation and the shutdown effect. Set to zero for silent transitions."],_category,[0,1,0.35,2],2] call CBA_fnc_addSetting;
["STB_Visr_mode","LIST",["Display","Automatic uses squad position. Manual views only change your own screen."],_category,
    [[5,1,2,3,0],["Automatic","Live - squad lead","Live - assistant lead","Live - corpsman","Off"],0],0] call CBA_fnc_addSetting;
["STB_Visr_readout","LIST",["Idle readout","Role default shows slot numbers for leaders and pulse for corpsmen."],_category,
    [[0,1,2,3,4,5],["Role default","Slot number","Spare magazines","Spare magazines / rounds","Heart rate","Callsign only"],0],2] call CBA_fnc_addSetting;
["STB_Visr_callsign","EDITBOX",["Personal ID","3-4 letters or digits, for example AWB. Leave blank for your in-game surname."],_category,"",2] call CBA_fnc_addSetting;
["STB_Visr_warn","COLOR","Stand by",_category,[1,0.75,0.39],0] call CBA_fnc_addSetting;
["STB_Visr_down","COLOR","Unconscious / unable",_category,[1,0.45,0.42],0] call CBA_fnc_addSetting;
["STB_Visr_scale","SLIDER","Scale",_category,[0.65,1.35,1,2],0] call CBA_fnc_addSetting;
["STB_Visr_offset","SLIDER",["Vertical offset","1080p pixels. Positive moves down."],_category,[-140,80,0,0],0] call CBA_fnc_addSetting;
["STB_Visr_lines","CHECKBOX","Fireteam lines",_category,true,0] call CBA_fnc_addSetting;

private _damage = ["62nd STB - VISR","Helmet damage"];
["STB_Visr_falseReturns","CHECKBOX",["Degraded tracker false contacts","Allow intermittent false readings on degraded motion trackers. Visual interference remains when disabled."],_damage,true,1] call CBA_fnc_addSetting;
["STB_Visr_extendedFaults","CHECKBOX",["Lasting subsystem faults","Medium hits can interrupt advanced systems for 30 seconds. Severe hits can degrade them until a VISR reboot. Jamming persists through reboot."],_damage,true,1] call CBA_fnc_addSetting;
["STB_Visr_damageEnabled","CHECKBOX",["Enable helmet damage effects","Direct head impacts temporarily disrupt an active helmet display. Turning this off restores the display."],_damage,true,0] call CBA_fnc_addSetting;
["STB_Visr_damageMinimum","LIST",["Minimum impact severity","Ignore lighter hits, including during recovery."],_damage,
    [[1,2,3],["All direct head hits","Moderate and severe","Severe only"],0],0] call CBA_fnc_addSetting;
["STB_Visr_damageDuration","SLIDER",["Disruption duration","Multiplier for new impacts. 0.5 halves the duration. 1 keeps standard timing. Each outage is capped at four seconds per hit."],_damage,[0.5,2,1,2],0] call CBA_fnc_addSetting;
["STB_Visr_damageInterrupt","CHECKBOX",["Interrupt recovery","Repeated hits interrupt recovery. When off, recovering systems finish uninterrupted and other systems can still be hit."],_damage,true,0] call CBA_fnc_addSetting;

private _systems = ["62nd STB - VISR","Helmet damage - affected systems"];
{
    _x params ["_id","_label"];
    [_id,"CHECKBOX",[_label,"Allow new impacts to disrupt this display. Existing effects finish normally."],_systems,true,0] call CBA_fnc_addSetting;
} forEach [
    ["STB_Visr_damageWeapons","Weapon information"],
    ["STB_Visr_damageHealth","Health and stamina"],
    ["STB_Visr_damageTracker","Motion tracker"],
    ["STB_Visr_damageCompass","Compass"],
    ["STB_Visr_damageSquad","Squad telemetry"]
];

// Client comfort controls leave signal loss and timing intact.
private _visuals = ["62nd STB - VISR","Helmet damage - visuals"];
["STB_Visr_damageShift","SLIDER",["Display movement","Horizontal displacement multiplier. Set to zero to keep readouts in place during interference."],_visuals,[0,1.5,1,2],2] call CBA_fnc_addSetting;
["STB_Visr_damageLines","SLIDER",["Scan line intensity","Fragment density multiplier. Zero hides the fragments. Color follows your HUD."],_visuals,[0,1.5,1,2],2] call CBA_fnc_addSetting;
