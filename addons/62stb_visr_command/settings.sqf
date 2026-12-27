private _category = "62nd STB - VISR";
["STB_Link_scaleOrders","CHECKBOX",["Scale order icons by distance","Enlarge nearby objectives and shrink distant ones. Labels retain their normal size."],[_category,"Silent orders"],true,2] call CBA_fnc_addSetting;
["STB_Visr_commandDamage","CHECKBOX",["Disrupt tactical commands","Link targeting, navigation, markers, ROE and communications to the existing helmet damage systems."],[_category,"Helmet damage"],true,0] call CBA_fnc_addSetting;
["STB_Link_range","SLIDER",["Direct helmet range (m)","Maximum direct radius is 100 m. Zero disables delivery. No radio required."],_category,[0,100,100,0],1] call CBA_fnc_addSetting;
["STB_Link_customSeconds","SLIDER",["Custom countdown (seconds)","Extra duration available for both independent and order-linked countdowns."],_category,[1,120,15,0],2] call CBA_fnc_addSetting;
