// Native attachment experiment. The per-frame handler manages the gesture,
// texture refresh and diagnostics. Only setup and mode changes touch the pose.
params ["_args", "_id"];
_args params ["_unit","_gesture","_vest","_deadline","_plate","_mode","_bind","_next","_logAt"];
private _stop = {
    params [["_reason",""]];
    if (!isNull _plate) then {detach _plate; deleteVehicle _plate;};
    [_id] call CBA_fnc_removePerFrameHandler;
    if (_reason != "") then {
        diag_log format ["[STB TACPAD] native failed: %1",_reason];
        systemChat ("TACPAD: " + _reason);
    };
};
if (isNull _unit || {player != _unit} || {!local _unit} || {!alive _unit}
    || {vest _unit != _vest} || {!isNull objectParent _unit}
    || {!("tcp_tacpad" in ((assignedItems _unit) apply {toLower _x}))}) exitWith {[] call _stop;};
if (toLower (gestureState _unit) != _gesture) exitWith {
    if (_mode != -1 || {time >= _deadline}) then {[] call _stop;};
};
private _phase = _unit getUnitMovesInfo 5;
private _slow = _gesture == "stb_tacpadslow";
if (_phase > ([0.665,0.888] select _slow)) exitWith {[] call _stop;};
if (_phase < ([0.305,0.112] select _slow)) exitWith {};

private _spawnPlate = {
    params ["_model"];
    createSimpleObject [format ["z\62stb\addons\62stb_compat_tcp_tacpad\screen\%1.p3d",_model],getPosWorld _unit,true]
};

// Discover points on the actual uniform. HitPoints selections alone do not
// establish that an animated memory point is available for attachTo.
if (_mode == -1) exitWith {
    private _names = (_unit selectionNames "Memory") apply {toLower _x};
    private _points = _names select {(_x find "left") == 0 && {(_x find "hand") >= 0 || {(_x find "forearm") >= 0}}};
    private _choices = ["leftforearmroll","leftforearm","lefthand","lefthandmiddle1","lefthandindex1"];
    private _index = _choices findIf {_x in _points && {vectorMagnitude (_unit selectionPosition [_x,"Memory"]) > 0.1}};
    diag_log format ["[STB TACPAD] native uniform=%1 armPoints=%2 memory=%3",uniform _unit,_points,_names];
    if (_index < 0) exitWith {["No usable left arm memory point. See RPT."] call _stop;};
    private _bone = _choices select _index;
    _plate = ["probe"] call _spawnPlate;
    if (isNull _plate) exitWith {["Could not create calibration plate."] call _stop;};
    _plate attachTo [_unit,[0,0,0],_bone,true];
    _plate setVectorDirAndUp [[0,1,0],[0,0,1]];
    _args set [4,_plate];
    _args set [5,-2];
    _args set [6,[_bone,diag_frameNo]];
};
if (isNull _plate || {attachedTo _plate != _unit}) exitWith {["Arm attachment unavailable. See RPT."] call _stop;};

// Read the engine's zero-offset frame once after it has propagated. Convert
// the known R3 hold into this frame, then keep the transform bone-local.
if (_mode == -2 && {diag_frameNo <= (_bind select 1) + 1}) exitWith {};
if (_mode == -2) then {
    private _origin = _unit selectionPosition ["spine3","Memory"];
    private _axes = _unit selectionVectorDirAndUp ["spine2","HitPoints"];
    if (vectorMagnitude (_axes select 0) < 0.5) then {_axes = _unit selectionVectorDirAndUp ["spine3","Memory"];};
    _axes params ["_forward","_up"];
    private _right = _forward vectorCrossProduct _up;
    private _rotate = {
        params ["_xAxis","_yAxis","_zAxis"];
        ((_right vectorMultiply _xAxis) vectorAdd (_forward vectorMultiply _yAxis)) vectorAdd (_up vectorMultiply _zAxis)
    };
    private _center = _origin vectorAdd ([-0.006,0.297,0.318] call _rotate);
    private _normal = vectorNormalized ([0.1753,-0.9127,0.3692] call _rotate);
    private _top = vectorNormalized (_normal vectorCrossProduct ([0.9837,0.1776,-0.0279] call _rotate));
    private _offset = _plate vectorWorldToModelVisual ((_unit modelToWorldVisualWorld _center) vectorDiff (_plate modelToWorldVisualWorld [0,0,0]));
    if (vectorMagnitude _right < 0.5 || {vectorMagnitude _origin < 0.1} || {vectorMagnitude _offset > 0.45}) then {
        diag_log format ["[STB TACPAD] native bad frame bone=%1 origin=%2 offset=%3",_bind select 0,_origin,_offset];
        _bind = [];
    } else {
        _bind = [_bind select 0,_offset,_plate vectorWorldToModelVisual (_unit vectorModelToWorldVisual _top),_plate vectorWorldToModelVisual (_unit vectorModelToWorldVisual _normal)];
        _args set [6,_bind];
    };
};
if (_bind isEqualTo []) exitWith {["Invalid arm transform. See RPT."] call _stop;};
_bind params ["_bone","_base","_top","_normal"];
// Native pass 3. The 75 mm map cleared the hinge by roughly 60 pixels.
// The framed model adds 4.58 mm of rim and two tabs below the active area.
// Compare a lower, nominal and higher mounting with the original bare map.
private _requested = missionNamespace getVariable ["STB_TACPAD_mode",0];
if (_mode != _requested) exitWith {
    detach _plate;
    private _models = ["mounted","mounted","mounted","glass","glass"];
    private _model = _models select _requested;
    if (_mode < 0 || {(_models select _mode) != _model}) then {
        deleteVehicle _plate;
        _plate = [_model] call _spawnPlate;
        _args set [4,_plate];
    };
    if (isNull _plate) exitWith {["Could not create display."] call _stop;};
    // Last two modes retain the proven raised map and check hinge occlusion
    // at greater outward clearance. Units are millimetres right/up/outward.
    private _settings = [[3,66,4],[3,61,4],[3,71,4],[0,75,4],[-4,34,34]] select _requested;
    _settings params ["_dx","_dy","_dz"];
    private _across = vectorNormalized (_top vectorCrossProduct _normal);
    private _offset = ((_base vectorAdd (_across vectorMultiply (_dx/1000))) vectorAdd (_top vectorMultiply (_dy/1000))) vectorAdd (_normal vectorMultiply (_dz/1000));
    _plate attachTo [_unit,_offset,_bone,true];
    _plate setVectorDirAndUp [_top,_normal];
    _args set [5,_requested];
    _args set [8,0];
    diag_log format ["[STB TACPAD] native3 mode=%1 bone=%2 offset=%3 top=%4 normal=%5",_requested,_bone,_offset,_top,_normal];
};
if (diag_tickTime < _next) exitWith {};
_args set [7,diag_tickTime + 0.05];
private _display = findDisplay "stb_tacpad_map";
if (!isNull _display) then {displayUpdate _display;};
if (diag_tickTime >= _logAt) then {
    _args set [8,diag_tickTime + 0.5];
    private _drawn = !isNull _display && {diag_tickTime - ((_display displayCtrl 101) getVariable ["STB_TACPAD_lastDraw",-10]) < 0.5};
    private _corners = [[-1,1],[1,1],[1,-1],[-1,-1]] apply {
        private _uv = worldToScreen (_plate modelToWorldVisual [(_x select 0)*0.04182, (_x select 1)*0.02091, 0]);
        if (_uv isEqualTo []) then {[]} else {
            [((_uv select 0)-safeZoneX)/safeZoneW, ((_uv select 1)-safeZoneY)/safeZoneH]
        }
    };
    diag_log format ["[STB TACPAD] native3 mode=%1 view=%2 attached=%3 corners=%4 ui=%5 draw=%6 phase=%7",_mode,cameraView,attachedTo _plate == _unit,_corners,!isNull _display,_drawn,_phase];
};
