// Read the existing 1erGTD lists. Never modify device eligibility or the Android UI.
params ["_map"];
if (isNull player) exitWith {};
private _pos = getPosASLVisual player;
private _scale = _map getVariable ["STB_TACPAD_scale", -1];
if (_scale < 0) then {
    // Match approximately 350 m of ground vertically on different terrains.
    (ctrlPosition _map) params ["_x0","_y0","_w","_h"];
    private _top = _map ctrlMapScreenToWorld [_x0 + _w/2, _y0];
    private _bottom = _map ctrlMapScreenToWorld [_x0 + _w/2, _y0 + _h];
    private _span = _top distance2D _bottom;
    _scale = 0.06;
    if (_span > 1 && {ctrlMapScale _map > 0}) then {
        _scale = (350 * ctrlMapScale _map / _span) max 0.001 min 10;
        _map setVariable ["STB_TACPAD_scale", _scale];
    };
};
_map ctrlMapAnimAdd [0, _scale, _pos];
ctrlMapAnimCommit _map;

private _ctab = isClass (configFile >> "CfgPatches" >> "ctab_core")
    && {!isNil "cTab_fnc_drawBftMarkers"}
    && {player isEqualTo (missionNamespace getVariable ["cTab_player", objNull])}
    && {!isNil "cTabBFTmembers"} && {!isNil "cTabBFTgroups"} && {!isNil "cTabBFTvehicles"};
private _own = true;
if (_ctab) then {
    if (!isNil "cTab_fnc_drawUserMarkers" && {!isNil "cTabUserMarkerList"}) then {
        [_map, false] call cTab_fnc_drawUserMarkers;
    };
    private _result = [_map, 0] call cTab_fnc_drawBftMarkers;
    if (!isNil "_result" && {_result isEqualType true}) then {_own = _result;};
};
if (_own) then {
    private _arrow = "\A3\ui_f\data\map\VehicleIcons\iconmanvirtual_ca.paa";
    _map drawIcon [_arrow, [0,0.05,0.09,1], _pos, 43, 43, getDirVisual player];
    _map drawIcon [_arrow, [0.1,1,0.8,1], _pos, 34, 34, getDirVisual player];
};
((ctrlParent _map) displayCtrl 102) ctrlSetText format [
    "%1     |     %2     |     %3°", ["TACPAD","cTab"] select _ctab, mapGridPosition player,
    [round (getDirVisual player) mod 360, 3] call CBA_fnc_formatNumber
];
_map setVariable ["STB_TACPAD_lastDraw", diag_tickTime];
