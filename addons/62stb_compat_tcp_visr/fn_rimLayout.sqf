// Use TCP's actual outline controls for safe-zone sizing and the current helmet's textures.
disableSerialization;
params ["_display","_class","_down"];
private _cfg = configFile >> "RscTitles" >> _class >> "controlsBackground";
private _ink = [
    profileNamespace getVariable ["IGUI_TEXT_RGB_R",0.87],
    profileNamespace getVariable ["IGUI_TEXT_RGB_G",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_B",1],
    profileNamespace getVariable ["IGUI_TEXT_RGB_A",0.8]
];
private _rims = [];
private _windows = [];
{
    _x params ["_type","_slot"];
    private _texture = getText (_cfg >> _slot >> "text");
    if (_texture != "") then {
        private _outline = _display ctrlCreate [_type,-1];
        _outline ctrlSetText _texture;
        _outline ctrlSetTextColor _ink;
        _outline ctrlSetFade 1;
        _outline ctrlCommit 0;
        _rims pushBack _outline;
        if (_slot == "visrLower") then {
            // Slide two small clipping windows over a fixed image. The texture
            // never stretches or moves relative to TCP's own lower rim.
            private _rect = ctrlPosition _outline;
            _rect params ["","","_width","_height"];
            {
                private _clip = _display ctrlCreate ["RscControlsGroupNoScrollbars",-1];
                private _strip = _display ctrlCreate ["RscPictureKeepAspect",-1,_clip];
                _strip ctrlSetText _texture;
                _strip ctrlSetTextColor _ink;
                _strip ctrlSetPosition [0,0,_width,_height];
                _strip ctrlCommit 0;
                _clip ctrlSetFade 1;
                _clip ctrlCommit 0;
                _windows pushBack [_clip,_strip,_rect,_x];
            } forEach [-1,1];
        };
    };
} forEach [["RscTCPVisrOutlineTop","visrUpper"],["RscTCPVisrOutlineBottom","visrLower"]];

private _scale = (safeZoneH / (1080*pixelH)) min (safeZoneW / (1920*pixelW));
private _sx = pixelW*_scale;
private _sy = pixelH*_scale;
private _cx = safeZoneX + safeZoneW/2;
private _cy = safeZoneY + safeZoneH/2;
private _arcs = [];
private _labels = [];
if (!_down) then {
    {
        private _arc = _display ctrlCreate ["RscPicture",-1];
        _arc ctrlSetText format ["\z\62stb\addons\62stb_compat_tcp_visr\ui\rim%1.paa",_x];
        _arc ctrlSetTextColor _ink;
        _arc ctrlSetPosition [_cx,_cy-256*_sy,128*_sx,512*_sy];
        _arc ctrlSetFade 1;
        _arc ctrlCommit 0;
        _arcs pushBack _arc;
    } forEach ["Left","Right"];
    private _id = [player,STB_Visr_callsign] call STB_Visr_fnc_tag;
    {
        _x params ["_text","_y","_font","_size"];
        private _label = _display ctrlCreate ["STB_VisrLabel",-1];
        _label ctrlSetPosition [_cx-260*_sx,_cy+_y*_sy,520*_sx,42*_sy];
        _label ctrlSetFont _font;
        _label ctrlSetFontHeight (_size*_sy);
        _label ctrlSetTextColor _ink;
        _label ctrlSetText _text;
        _label ctrlSetFade 1;
        _label ctrlCommit 0;
        _labels pushBack _label;
    } forEach [[format ["UNSC   /   VISR    /    %1",_id],76,"NormativeProBold",28],
        ["OPTICS",116,"NormativeProRegular",24]];
};
_display setVariable ["rim",[_rims,_windows,_arcs,_labels,_cx,_sx]];
