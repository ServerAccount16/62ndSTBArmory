disableSerialization;
if (STB_Visr_mode != 6) exitWith {};
if (isNull (uiNamespace getVariable ["STB_Visr_display",displayNull])) exitWith {};
STB_Visr_started = diag_tickTime;
if (!isNil "STB_Visr_animator") exitWith {};
STB_Visr_animator = [{
    disableSerialization;
    params ["","_handle"];
    private _display = uiNamespace getVariable ["STB_Visr_display",displayNull];
    if (isNull _display || {STB_Visr_started < 0}) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        STB_Visr_animator = nil;
        STB_Visr_started = -1;
    };
    private _t = diag_tickTime - STB_Visr_started;
    private _color = +(_display getVariable ["STB_Visr_palette",[1,1,1,1]]);
    private _alpha = _color select 3;
    private _rgb = _color select [0,3];
    private _bright = _rgb apply {(_x * 1.3) min 1};
    private _delta = _bright vectorDiff _rgb;
    private _end = 10;
    {
        _x params ["_bar","_slot","_edge","_rim"];
        private _level = 0.36;
        if (_t < 2.7) then {
            _level = 0.36 + 0.64 * ((sin (180*_t/1.35))^2);
        } else {
            // Simulate staggered replies. RAY remains unresponsive.
            if (_slot != 6 && {_t >= 2.9 + 0.55*_forEachIndex}) then {_level = 1};
        };
        private _idle = [0.56,0] select (STB_Visr_role == 4);
        _level = linearConversion [_end-1,_end,_t,_level,_idle,true];
        // Only emphasize pulse crests and confirmed replies. Both extra layers
        // disappear completely when the original idle level is restored.
        private _gain = linearConversion [0.56,1,_level,0,1,true];
        private _peak = _alpha * _gain;
        _edge ctrlSetTextColor [0,0,0,0.48*_peak];
        _rim ctrlSetTextColor (_bright + [0.85*_peak]);
        private _lit = _rgb vectorAdd (_delta vectorMultiply _gain);
        _bar ctrlSetTextColor (_lit + [(_alpha * _level + 0.25*_peak) min 1]);
    } forEach (_display getVariable ["STB_Visr_bars",[]]);
    if (_t >= _end) then {
        STB_Visr_started = -1;
        [_handle] call CBA_fnc_removePerFrameHandler;
        STB_Visr_animator = nil;
    };
},0] call CBA_fnc_addPerFrameHandler;
