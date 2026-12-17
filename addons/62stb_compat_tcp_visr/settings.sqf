private _category = "62nd STB - VISR";
["STB_Visr_bootEnabled","CHECKBOX",["Boot sequence","Play the first time you enable VISR after putting on your helmet. Press again to cancel."],_category,true,2] call CBA_fnc_addSetting;
["STB_Visr_shutdownEnabled","CHECKBOX",["Shutdown effect","Briefly sweep the lower rim inward when switching VISR off manually."],_category,true,2] call CBA_fnc_addSetting;
["STB_Visr_powerVolume","SLIDER",["Power tone volume","Every manual activation and the shutdown effect. Set to zero for silent transitions."],_category,[0,1,0.35,2],2] call CBA_fnc_addSetting;
["STB_Visr_aiTest","LIST",["AI ready-check test","Live roster only. Requires a solo group. Pick a pattern before starting a check."],_category,
    [[0,1,2],["Off","All ready","Mixed replies"],0],2] call CBA_fnc_addSetting;
["STB_Visr_mode","LIST",["Display","Automatic uses squad position. Manual views only change your own screen."],_category,
    [[5,1,2,3,0,6],["Automatic","Live - squad lead","Live - assistant lead","Live - corpsman","Off","Simulated preview"],0],0] call CBA_fnc_addSetting;
["STB_Visr_readout","LIST",["Idle readout","Role default shows slot numbers for leaders and pulse for corpsmen."],_category,
    [[0,1,2,3,4,5],["Role default","Slot number","Spare magazines","Spare magazines / rounds","Heart rate","Callsign only"],0],2] call CBA_fnc_addSetting;
["STB_Visr_callsign","EDITBOX",["Personal ID","3-4 letters or digits, for example AWB. Leave blank for your in-game surname."],_category,"",2] call CBA_fnc_addSetting;
["STB_Visr_role","LIST",["Simulated roster","Local test data only. Enable TCP VISR to display."],_category,
    [[0,1,2,3,4],["Off","Squad lead","Assistant lead","Corpsman","Rifleman (prompt only)"],0],0] call CBA_fnc_addSetting;
["STB_Visr_warn","COLOR","Stand by / preview warning",_category,[1,0.75,0.39],0] call CBA_fnc_addSetting;
["STB_Visr_down","COLOR","Unconscious / unable",_category,[1,0.45,0.42],0] call CBA_fnc_addSetting;
["STB_Visr_scale","SLIDER","Scale",_category,[0.65,1.35,1,2],0] call CBA_fnc_addSetting;
["STB_Visr_offset","SLIDER",["Vertical offset","1080p pixels. Positive moves down."],_category,[-140,80,0,0],0] call CBA_fnc_addSetting;
["STB_Visr_lines","CHECKBOX","Fireteam lines",_category,true,0] call CBA_fnc_addSetting;
