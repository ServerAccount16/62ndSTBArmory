params ["_command"];
STB_Link_orderSerial = 0;
// No default ROE or weapon restrictions.
STB_Link_roe = [];
STB_Link_timer = [];
STB_Link_hudHandle = -1;
// TCP uses different health group offsets on ODST, ECH43 and glasses.
// Reserve the taller expanded label even when the short code is showing.
STB_Link_roeAnchor = {
    disableSerialization;
    params ["_sy"];
    private _bar = uiNamespace getVariable ["TCP_VISR_HEALTHBAR_CTRLGROUP",controlNull];
    private _cx = safeZoneX + safeZoneW / 2;
    private _bottom = safeZoneY + 0.1955 * (safeZoneH min (safeZoneW / sqrt (16 / 9)));
    if (!isNull _bar) then {
        (ctrlPosition _bar) params ["_xPos","_yPos","_width","_height"];
        if (_width > 0 && {_height > 0}) then {
            _cx = _xPos + _width / 2;
            _bottom = _yPos + _height;
        };
    };
    [_cx,_bottom + 20 * _sy]
};
STB_Link_wake = {
    if (STB_Link_hudHandle < 0) then {
        STB_Link_hudHandle = [STB_Link_fnc_commandHUD,0.05,[]] call CBA_fnc_addPerFrameHandler;
    };
};
STB_Link_running = {
    STB_Link_timer isNotEqualTo [] && {serverTime < (STB_Link_timer select 0)}
};
STB_Link_orderIndex = {
    STB_Link_marks findIf {((_x select 0) select 3) == "order" && {serverTime < (_x select 2)}}
};
private _add = {
    params ["_parent","_id","_title","_icon","_statement","_condition",["_data",[]],["_modify",{}]];
    private _file = "";
    if (_icon != "") then {_file = format ["\z\62stb\addons\62stb_visr_command\ui\%1.paa",_icon]};
    private _item = ["STB_Link_" + _id,_title,_file,_statement,_condition,{},_data,[0,0,0],2,[false,false,false,false,false],_modify] call ace_interact_menu_fnc_createAction;
    ["CAManBase",1,_parent,_item,true] call ace_interact_menu_fnc_addActionToClass
};
private _tint = {
    params ["","","","_action"];
    _action set [2,[_action select 2,(call STB_Link_textColor) call BIS_fnc_colorRGBAtoHTML]];
};
private _log = ["STB_Link_log","Command Log","",{},{
    call STB_Link_active && {STB_Visr_mode != 0} && {call STB_Link_history isNotEqualTo []}
},STB_Link_fnc_logMenu] call ace_interact_menu_fnc_createAction;
["CAManBase",1,["ACE_SelfActions","STB_Visr"],_log,true] call ace_interact_menu_fnc_addActionToClass;
private _targets = ["STB_Link_targets","Target","",{},STB_Link_canCommand,STB_Link_fnc_targets,[],[0,0,0],2,[false,false,false,false,false],{
    params ["","","","_action"];
    (call STB_Link_fnc_authority) params ["_level","","_regular"];
    private _role = ["","Team lead",["Acting SL","SL"] select _regular] select _level;
    private _target = [] call STB_Link_fnc_audience;
    _action set [1,format ["Target - %1  (%2)",_target param [1,"Reselect"],_role]];
}] call ace_interact_menu_fnc_createAction;
["CAManBase",1,_command,_targets,true] call ace_interact_menu_fnc_addActionToClass;
private _sequence = ["STB_Link_sequence","Sequence","",{},{
    call STB_Link_canDesignate && {call STB_Link_canCommand || {STB_Link_plan isNotEqualTo []}}
},STB_Link_fnc_sequenceMenu,[],[0,0,0],2,[false,false,false,false,false],{
    params ["","","","_action"];
    private _count = count STB_Link_plan;
    if (_count > 0) then {
        _action set [1,[format ["Sequence  %1/%2",STB_Link_stage,_count],format ["Sequence  (%1 queued)",_count]] select (STB_Link_stage == 0)];
    };
}] call ace_interact_menu_fnc_createAction;
["CAManBase",1,_command,_sequence,true] call ace_interact_menu_fnc_addActionToClass;
private _respond = ["STB_Link_respond","Respond","",{},{
    call STB_Link_active && {STB_Visr_mode != 0} && {call STB_Link_orderIndex >= 0}
},STB_Link_fnc_responses,[],[0,0,0],2,[false,false,false,false,false],{
    params ["","","","_action"];
    private _index = call STB_Link_orderIndex;
    if (_index >= 0) then {
        private _spec = (STB_Link_marks select _index) select 0;
        _action set [1,"Respond to " + (_spec select 0)];
        _action set [2,[_spec select 2,(call STB_Link_textColor) call BIS_fnc_colorRGBAtoHTML]];
    };
}] call ace_interact_menu_fnc_createAction;
["CAManBase",1,["ACE_SelfActions","STB_Visr"],_respond,true] call ace_interact_menu_fnc_addActionToClass;
private _roe = [_command,"roe","Rules of Engagement","roe",{},{call STB_Link_active && {((call STB_Link_fnc_authority) select 0) == 2}},[],_tint] call _add;
{
    _x params ["_code","_name"];
    [_roe,"roe_" + _code,_name,"",{
        if ([] call STB_Link_fnc_blocked) exitWith {};
        (_this select 2) params ["_code","_name"];
        if (((call STB_Link_fnc_authority) select 0) != 2) exitWith {};
        [_code,toUpper _name] call STB_Link_setROE;
    },{true},_x,{
        params ["","","_data","_action"];
        if (STB_Link_roe isNotEqualTo [] && {(STB_Link_roe select 0) == (_data select 0)}) then {
            _action set [1,(_data select 1) + "  [current]"];
        };
    }] call _add;
} forEach [["FREE","Weapons Free"],["TIGHT","Weapons Tight"],["RFO","Return Fire Only"],["HOLD","Hold Fire"]];
[_roe,"roe_clear","Clear ROE","",{
    if (((call STB_Link_fnc_authority) select 0) == 2 && {!([] call STB_Link_fnc_blocked)}) then {["",""] call STB_Link_setROE};
},{STB_Link_roe isNotEqualTo []}] call _add;

private _clock = [_command,"clock","Countdown","countdown",{},{
    call STB_Link_canDesignate && {call STB_Link_canCommand} && {!(call STB_Link_running)}
},[],_tint] call _add;
private _linked = [_clock,"linked","For active order","countdown",{},{
    private _index = call STB_Link_orderIndex;
    _index >= 0 && {((STB_Link_marks select _index) select 10) == player}
},[],{
    params ["","","","_action"];
    private _index = call STB_Link_orderIndex;
    if (_index >= 0) then {
        _action set [1,format ["For %1",((STB_Link_marks select _index) select 0) select 0]];
    };
    _action set [2,[_action select 2,(call STB_Link_textColor) call BIS_fnc_colorRGBAtoHTML]];
}] call _add;
{
    private _path = _x;
    private _bind = _forEachIndex == 1;
    {
        [_path,format ["timer_%1_%2",_bind,_x],format ["%1 seconds",_x],"",{
            (_this select 2) params ["_seconds","_bind"];
            if (_seconds == -1) then {_seconds = round STB_Link_customSeconds};
            [_seconds,_bind] call STB_Link_fnc_countdown;
        },{
            !(call STB_Link_running) && {!((_this select 2) select 1) || {call STB_Link_orderIndex >= 0}}
        },[_x,_bind],{
            params ["","","_data","_action"];
            if ((_data select 0) == -1) then {
                _action set [1,format ["Custom (%1 s)",round STB_Link_customSeconds]];
            };
        }] call _add;
    } forEach [3,5,10,30,-1];
} forEach [_clock,_linked];
// The emergency action stays one level below VISR even during the shortest timer.
{
    [_x,"abort","Abort countdown","abort",{[0] call STB_Link_fnc_countdown},{
        call STB_Link_running && {(STB_Link_timer select 8) == player}
    },[],{
        params ["","","","_action"];
        _action set [2,[_action select 2,(call STB_Link_errorColor) call BIS_fnc_colorRGBAtoHTML]];
    }] call _add;
} forEach [["ACE_SelfActions","STB_Visr"],_command];
