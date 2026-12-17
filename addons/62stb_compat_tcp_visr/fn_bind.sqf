private _ace = !isNil "ace_interact_menu_fnc_createAction";
if (_ace) then {
    private _menu = ["STB_Visr","VISR","",{},{
        STB_Visr_mode != 0 && {!(isNull (uiNamespace getVariable ["STB_Visr_display",displayNull]))}
    },{},[],[0,0,0],2,[false,true,false,false,false]] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,["ACE_SelfActions"],_menu,true] call ace_interact_menu_fnc_addActionToClass;
};
{
    _x params ["_id","_title","_key"];
    private _name = "STB_Visr_" + _id;
    ["62nd STB - VISR",_name,_title,_key,"",[0,[false,false,false]],false] call CBA_fnc_addKeybind;
    if (_ace) then {
        private _item = [_name,_title,"",
            {[_this select 2,true] call STB_Visr_fnc_action},
            {[_this select 2] call STB_Visr_fnc_action},
            {},_id,[0,0,0],2,[false,true,false,false,false]
        ] call ace_interact_menu_fnc_createAction;
        ["CAManBase",1,["ACE_SelfActions","STB_Visr"],_item,true] call ace_interact_menu_fnc_addActionToClass;
    };
} forEach [
    ["names","Show live roster names",{["names",true] call STB_Visr_fnc_action; false}],
    ["ammo","Ammo check - magazines",{["ammo",true] call STB_Visr_fnc_action; false}],
    ["detail","Ammo check - magazines / rounds",{["detail",true] call STB_Visr_fnc_action; false}],
    ["start","Start ready check",{["start",true] call STB_Visr_fnc_action; false}],
    ["ready","Ready",{["ready",true] call STB_Visr_fnc_action; false}],
    ["wait","Stand by",{["wait",true] call STB_Visr_fnc_action; false}],
    ["unable","Unable",{["unable",true] call STB_Visr_fnc_action; false}]
];
