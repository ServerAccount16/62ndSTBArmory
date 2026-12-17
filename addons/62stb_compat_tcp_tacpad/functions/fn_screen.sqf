// This handler only lives during a locally requested wrist check.
params ["_args", "_id"];
_args params ["_unit", "_gesture", "_vest", "_deadline", "_track", "_next", "_nextLog"];
disableSerialization;
private _watch = uiNamespace getVariable ["STB_TACPAD_watch", displayNull];
private _clearWatch = {
    if (!isNull _watch) then {
        ("STB_TACPAD_watchLayer" call BIS_fnc_rscLayer) cutText ["","PLAIN"];
    };
};
private _phase = if (isNull _unit) then {1} else {_unit getUnitMovesInfo 5};
private _playing = !isNull _unit && {toLower (gestureState _unit) == _gesture};
private _inspection = _gesture == "stb_tacpadslow";
if (!_playing && {time < _deadline} && {isNull _watch}) exitWith {};
if (!_playing || {_phase > ([0.665,0.888] select _inspection)} || {isNull _unit} || {!alive _unit}
    || {player != _unit} || {vest _unit != _vest} || {!isNull objectParent _unit}
    || {!("tcp_tacpad" in ((assignedItems _unit) apply {toLower _x}))}) exitWith {
    call _clearWatch;
    [_id] call CBA_fnc_removePerFrameHandler;
};
if (_phase < ([0.305,0.112] select _inspection) || {visibleMap} || {cameraView != "INTERNAL"} || {cameraOn != _unit}) exitWith {
    call _clearWatch;
    _args set [4,[]];
};

// Fit 8. Bind a short horizontal line on the settled R3 pad to the forearm.
// Only its change in projection drives the watch. Absolute world placement
// varied between holds even with the bezel in the same screen position.
private _sample = {
    private _joint = _unit selectionPosition ["leftforearm","HitPoints"];
    (_unit selectionVectorDirAndUp ["leftforearm","HitPoints"]) params ["_dir","_vertical"];
    private _side = vectorNormalized (_dir vectorCrossProduct _vertical);
    if (vectorMagnitude _side < 0.9 || {vectorMagnitude _joint < 0.1}) exitWith {[]};
    _dir = vectorNormalized _dir;
    _vertical = _side vectorCrossProduct _dir;
    private _bind = _track param [0,[]];
    if (_bind isEqualTo []) then {
        private _origin = _unit selectionPosition ["spine3","Memory"];
        (_unit selectionVectorDirAndUp ["spine2","HitPoints"]) params ["_forward","_up"];
        private _right = _forward vectorCrossProduct _up;
        if (vectorMagnitude _right > 0.5 && {vectorMagnitude _origin > 0.1}) then {
            // R3 screen center and half-width in the spine frame, metres.
            private _center = ((_origin vectorAdd (_right vectorMultiply -0.006)) vectorAdd (_forward vectorMultiply 0.297)) vectorAdd (_up vectorMultiply 0.318);
            private _edge = ((_right vectorMultiply 0.041) vectorAdd (_forward vectorMultiply 0.007)) vectorAdd (_up vectorMultiply -0.002);
            if (_center distance _joint < 0.35) then {
                _bind = [_center vectorDiff _edge,_center vectorAdd _edge] apply {
                    private _offset = _x vectorDiff _joint;
                    [_side vectorDotProduct _offset,_dir vectorDotProduct _offset,_vertical vectorDotProduct _offset]
                };
            };
        };
    };
    if (_bind isEqualTo []) exitWith {[]};
    private _ends = _bind apply {
        private _point = ((_joint vectorAdd (_side vectorMultiply (_x select 0))) vectorAdd (_dir vectorMultiply (_x select 1))) vectorAdd (_vertical vectorMultiply (_x select 2));
        private _uv = worldToScreen (_unit modelToWorldVisual _point);
        if (_uv isEqualTo []) then {[]} else {
            [((_uv select 0)-safeZoneX)/safeZoneW,((_uv select 1)-safeZoneY)/safeZoneH]
        }
    };
    if ([] in _ends) exitWith {[]};
    _ends params ["_left","_rightEnd"];
    private _dx = (_rightEnd select 0) - (_left select 0);
    private _dy = ((_rightEnd select 1) - (_left select 1)) / (getResolution select 4);
    if (_dx < 0.05 || {_dx > 0.75}) exitWith {[]};
    [_bind, [((_left select 0)+(_rightEnd select 0))/2,((_left select 1)+(_rightEnd select 1))/2,sqrt (_dx*_dx + _dy*_dy),_dy atan2 _dx]]
};

private _legacy = missionNamespace getVariable ["STB_TACPAD_legacy",false];
private _motion = [0,0,1,0];
private _sampled = call _sample;
if (_sampled isNotEqualTo []) then {
    _sampled params ["_binding","_now"];
    if (_track isEqualTo []) then {
        _track = [_binding,_now,_motion];
        _args set [4,_track];
    };
    private _base = _track select 1;
    private _last = _track select 2;
    private _change = [
        (_now select 0)-(_base select 0), (_now select 1)-(_base select 1),
        (_now select 2)/(_base select 2), (_now select 3)-(_base select 3)
    ];
    // Keep Fit 7 running in parallel so switching modes never resets the bind.
    private _dt = diag_deltaTime min 0.05;
    private _alpha = 1 - exp (-40 * _dt);
    private _rates = [0.8,1.4,2,90];
    private _previous = _track param [3,_change];
    private _filtered = [];
    private _comparison = [];
    // Smooth only small tremors. At 1080p the maximum positional residual
    // from the filter is under 2 pixels, even on sudden changes of direction.
    private _bands = [0.003,0.005,0.015,0.6];
    {
        private _limit = (_rates select _forEachIndex) * _dt;
        private _old = _last select _forEachIndex;
        _comparison pushBack (_old + (((_x - _old)*_alpha) max (-_limit) min _limit));
        private _error = _x - (_previous select _forEachIndex);
        private _gain = _alpha max ((abs _error / (_bands select _forEachIndex)) min 1);
        _filtered pushBack (_x - _error * (1 - _gain));
    } forEach _change;
    _track set [2,_comparison];
    _track set [3,_filtered];
    _motion = [_filtered,_comparison] select _legacy;
};
_motion params ["_du","_dv","_zoom","_roll"];
private _fit = missionNamespace getVariable ["STB_TACPAD_watchFit",[0.519,0.662,0.20,1.105]];
_fit params ["_u","_v","_distance","_scale"];
if (isNull _watch) then {
    ("STB_TACPAD_watchLayer" call BIS_fnc_rscLayer) cutRsc ["STB_TacpadWatch","PLAIN",0,false];
    _watch = uiNamespace getVariable ["STB_TACPAD_watch",displayNull];
};
private _glass = _watch displayCtrl 103;
if (!isNull _glass) then {
    private _show = _sampled isNotEqualTo [] && {abs _du < 0.42} && {abs _dv < 0.58};
    _glass ctrlShow _show;
    if (_show) then {
        _glass ctrlSetPosition [safeZoneX + safeZoneW * (_u + _du), _distance, safeZoneY + safeZoneH * (_v + _dv)];
        _glass ctrlSetModelScale (_scale * (_zoom max 0.65 min 1.6));
        private _c = cos _roll;
        private _s = sin _roll;
        private _axes = [[0.004,0.361,0.932],[0.10,-0.928,0.359]] apply {
            _x params ["_a","_b","_z"];
            [_a*_c + _z*_s,_b,_z*_c - _a*_s]
        };
        _glass ctrlSetModelDirAndUp _axes;
    };
};

if (diag_tickTime < _next) exitWith {};
_args set [5,diag_tickTime + 0.05];
private _display = findDisplay "stb_tacpad_map";
if (!isNull _display) then {displayUpdate _display;};
if (diag_tickTime >= _nextLog && {_inspection || {_phase >= 0.48}}) then {
    _args set [6,diag_tickTime + ([1,0.10] select _inspection)];
    private _drawn = !isNull _display && {diag_tickTime - ((_display displayCtrl 101) getVariable ["STB_TACPAD_lastDraw",-10]) < 0.5};
    diag_log format ["[STB TACPAD] fit8 legacy=%1 sample=%2 motion=%3 shown=%4 draw=%5 phase=%6", _legacy, _sampled param [1,[]], _motion, !isNull _glass && {ctrlShown _glass}, _drawn, _phase];
};
