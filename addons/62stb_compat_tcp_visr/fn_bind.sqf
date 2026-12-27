private _ace = !isNil "ace_interact_menu_fnc_createAction";
if (_ace) then {
    private _menu = ["STB_Visr","VISR","\z\62stb\addons\62stb_compat_tcp_visr\ui\visrMenu.paa",{},{
        call STB_Visr_systemAvailable
    },{},[],[0,0,0],2,[false,true,false,false,false],{
        params ["","","","_action"];
        private _tint = [
            profileNamespace getVariable ["IGUI_TEXT_RGB_R",0.87],
            profileNamespace getVariable ["IGUI_TEXT_RGB_G",1],
            profileNamespace getVariable ["IGUI_TEXT_RGB_B",1],
            profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]
        ] call BIS_fnc_colorRGBAtoHTML;
        _action set [2,[_action select 2,_tint]];
    }] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,["ACE_SelfActions"],_menu,true] call ace_interact_menu_fnc_addActionToClass;
    // ACE appends inherited actions and has no priority parameter. Wait for the
    // active class tree, then move the entire VISR node with its registered children.
    ["ace_interactMenuOpened",{
        params ["_menuType"];
        if (_menuType != 1 || {isNil "ACE_player"} || {isNil "ace_interact_menu_ActSelfNamespace"}) exitWith {};
        private _trees = ace_interact_menu_ActSelfNamespace;
        if !(_trees isEqualType createHashMap) exitWith {};
        private _roots = _trees getOrDefault [typeOf ACE_player,[]];
        private _root = _roots findIf {((_x select 0) select 0) == "ACE_SelfActions"};
        if (_root < 0) exitWith {};
        private _children = (_roots select _root) select 1;
        private _index = _children findIf {((_x select 0) select 0) == "STB_Visr"};
        if (_index > 0) then {
            private _entry = _children deleteAt _index;
            _children insert [0,[_entry]];
        };
    }] call CBA_fnc_addEventHandler;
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
    ["diagnostics","System diagnostics",{["diagnostics",true] call STB_Visr_fnc_action; false}],
    ["reboot","Reboot VISR",{["reboot",true] call STB_Visr_fnc_action; false}],
    ["emergency","Enter degraded mode",{["emergency",true] call STB_Visr_fnc_action; false}],
    ["normal","Exit degraded mode",{["normal",true] call STB_Visr_fnc_action; false}],
    ["names","Show live roster names",{["names",true] call STB_Visr_fnc_action; false}],
    ["ammo","Ammo check - magazines",{["ammo",true] call STB_Visr_fnc_action; false}],
    ["detail","Ammo check - magazines / rounds",{["detail",true] call STB_Visr_fnc_action; false}],
    ["start","Start ready check",{["start",true] call STB_Visr_fnc_action; false}],
    ["ready","Ready",{["ready",true] call STB_Visr_fnc_action; false}],
    ["wait","Stand by",{["wait",true] call STB_Visr_fnc_action; false}],
    ["unable","Unable",{["unable",true] call STB_Visr_fnc_action; false}]
];
