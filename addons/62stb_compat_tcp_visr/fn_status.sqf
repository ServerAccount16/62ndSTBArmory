/* Animate only while a live check is visible. Match each answer to the unit
   currently occupying this seat, even if a slot changed during the check. */
disableSerialization;
params ["","_handle"];
private _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
private _finish = {
    [_handle] call CBA_fnc_removePerFrameHandler;
    STB_Visr_liveAnimator = nil;
};
if (isNull _display || {STB_Visr_mode in [0,6]}) exitWith {call _finish};
private _palette = _display getVariable ["STB_Visr_palette",[]];
if (_palette isEqualTo []) exitWith {call _finish};
private _bars = _display getVariable "STB_Visr_bars";
private _alpha = _palette select 3;
private _prompt = (_display getVariable "STB_Visr_view") == 4;
if (STB_Visr_check isEqualTo []) exitWith {
    private _idle = +_palette;
    _idle set [3,[0.56*_alpha,0] select _prompt];
    {
        _x params ["_bar","","_edge","_rim"];
        _bar ctrlSetTextColor _idle;
        _edge ctrlSetTextColor [0,0,0,0];
        _rim ctrlSetTextColor [0,0,0,0];
    } forEach _bars;
    (_display getVariable "STB_Visr_caption") ctrlSetText "";
    call _finish;
};
STB_Visr_check params ["","_end","_caller","_audience","_answers","_seat",["_bots",[]]];
private _t = diag_tickTime - STB_Visr_checkStart;
private _myIndex = _audience find player;
if (_myIndex < 0) exitWith {STB_Visr_check = []};
private _mine = _answers select _myIndex;
private _label = ["SQUAD","FIRETEAM"] select (_seat == 4);
if (_bots isNotEqualTo []) then {_label = "AI TEST"};
private _response = ["RESPOND","READY","STAND BY","UNABLE"] select (_mine max 0);
private _caption = _display getVariable "STB_Visr_caption";
private _remaining = ceil ((_end-serverTime) max 0);
private _confirmed = 0;
private _eligible = {
    alive _this && {group _this == group player} && {(isPlayer _this) isNotEqualTo (_this in _bots)}
};
{
    if (_x == 1 && {(_audience select _forEachIndex) call _eligible}) then {_confirmed = _confirmed + 1};
} forEach _answers;
private _text = format ["%1 CHECK    %2    %3s",_label,_response,_remaining];
if (_caller == player) then {
    _text = format ["%1 CHECK    %2/%3 READY    %4    %5s",_label,_confirmed,count _audience,_response,_remaining];
};
if ((_display getVariable ["STB_Visr_namesUntil",0]) > 0) then {_text = ""};
if (ctrlText _caption != _text) then {_caption ctrlSetText _text};
{
    _x params ["_bar","_slot","_edge","_rim"];
    private _unit = if (_prompt) then {player} else {STB_Visr_currentOrder select _slot};
    private _index = _audience find _unit;
    private _reply = -1;
    if (_index >= 0 && {_unit call _eligible}) then {
        _reply = _answers select _index;
    };
    private _base = switch (_reply) do {
        case 2: {STB_Visr_warn};
        case 3: {STB_Visr_down};
        default {_palette};
    };
    private _level = [0,0.36,1,1,1] select (_reply+1);
    if (_reply == 0 && {_t < 2.7}) then {
        _level = 0.36 + 0.64 * ((sin (180*_t/1.35))^2);
    };
    private _idle = [0.56,0] select _prompt;
    private _fade = linearConversion [0,1,_end-serverTime,0,1,true];
    _level = _idle + (_level-_idle)*_fade;
    private _gain = linearConversion [0.56,1,_level,0,1,true];
    private _rgb = _palette select [0,3];
    _rgb = _rgb vectorAdd (((_base select [0,3]) vectorDiff _rgb) vectorMultiply _fade);
    private _bright = _rgb apply {(_x*1.3) min 1};
    private _lit = _rgb vectorAdd ((_bright vectorDiff _rgb) vectorMultiply _gain);
    private _peak = _alpha*_gain;
    _edge ctrlSetTextColor [0,0,0,0.48*_peak];
    _rim ctrlSetTextColor (_bright + [0.85*_peak]);
    _bar ctrlSetTextColor (_lit + [(_alpha*_level + 0.25*_peak) min 1]);
} forEach _bars;
