disableSerialization;
if (!(call STB_Link_canDesignate) || {dialog} || {isNull findDisplay 46}) exitWith {};
if ([!(_this select 4)] call STB_Link_fnc_blocked) exitWith {};
private _ref = [];
if ((_this select 3) == "order") then {
    _ref = ([[],true] call STB_Link_fnc_audience) param [0,[]];
};
if ((_this select 3) == "order" && {_ref isEqualTo []}) exitWith {};
if (_this select 4) exitWith {[_this,player,-1,false,_ref] call STB_Link_fnc_place};
if !(createDialog "STB_Link_Designation") exitWith {};
private _display = uiNamespace getVariable ["STB_Link_dialog",displayNull];
if (isNull _display) exitWith {closeDialog 0};
// Use the same DefaultAction interception as ACE interaction. Keep it
// through teardown, even if another display forces us out mid-click.
private _block = [player,"DefaultAction",{true},{}] call ace_common_fnc_addActionEventHandler;
if (isNil "_block" || {_block < 0}) exitWith {_display closeDisplay 2};
_display setVariable ["block",[player,"DefaultAction",_block]];
_display displayAddEventHandler ["Unload",{
    private _display = _this select 0;
    private _handle = _display getVariable ["handler",-1];
    if (_handle >= 0) then {[_handle] call CBA_fnc_removePerFrameHandler};
    [{
        !alive (_this select 0) || {diag_tickTime >= (_this select 3) && {inputAction "DefaultAction" <= 0}}
    },{
        if (!isNull (_this select 0)) then {(_this select [0,3]) call ace_common_fnc_removeActionEventHandler};
    },(_display getVariable "block") + [diag_tickTime + 0.15]] call CBA_fnc_waitUntilAndExecute;
}];
_display setVariable ["order",_this];
_display setVariable ["audience",_ref];
_display setVariable ["directional",(_this select 0) in ["Observe","Suppress","Hold","Breach","Fall Back"]];
_display setVariable ["anchor",[]];
_display setVariable ["wearer",[player,headgear player,goggles player]];
_display setVariable ["buttons",[]];
_display setVariable ["choice",""];
_display setVariable ["ready",diag_tickTime + 0.2];
_display displayAddEventHandler ["MouseButtonDown",{[_this,true] call STB_Link_fnc_mouse}];
_display displayAddEventHandler ["MouseButtonUp",{[_this,false] call STB_Link_fnc_mouse}];
_display displayAddEventHandler ["KeyDown",{
    params ["_display","_key"];
    if (_key != 1) exitWith {false};
    _display setVariable ["choice","cancel"];
    true
}];
private _glyph = _display ctrlCreate ["RscPicture",-1];
private _caption = _display ctrlCreate ["STB_VisrLabel",-1];
private _help = _display ctrlCreate ["STB_VisrLabel",-1];
{_x ctrlEnable false} forEach [_glyph,_caption,_help];
_glyph ctrlSetText (_this select 2);
private _scale = ((safeZoneH / pixelH / 1080) min (safeZoneW / pixelW / 1920)) * STB_Visr_scale;
private _sx = pixelW * _scale;
private _sy = pixelH * _scale;
{
    _x ctrlSetPosition [0.5 - 235*_sx,0.5 + safeZoneH * 0.22 + _forEachIndex*32*_sy,470*_sx,32*_sy];
    _x ctrlSetFontHeight (([23,18] select _forEachIndex)*_sy);
    _x ctrlCommit 0;
} forEach [_caption,_help];
_display setVariable ["widgets",[_glyph,_caption,_help,_sx,_sy]];
private _arrows = [0,1,2] apply {
    private _ctrl = _display ctrlCreate ["RscPicture",-1];
    _ctrl ctrlEnable false;
    _ctrl ctrlShow false;
    _ctrl ctrlSetText "\z\62stb\addons\62stb_visr_command\ui\edge.paa";
    _ctrl
};
_display setVariable ["arrows",_arrows];
setMousePosition [0.5,0.5];
private _handle = [STB_Link_fnc_preview,0,[]] call CBA_fnc_addPerFrameHandler;
_display setVariable ["handler",_handle];
