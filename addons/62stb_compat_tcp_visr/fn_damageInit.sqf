// HitPart runs where the shooter is local. Observe player targets on every host,
// including dedicated servers and headless clients. Forward only direct head contacts.
STB_Visr_impact_observed = [];
private _watch = {
    private _players = if (isMultiplayer) then {allPlayers} else {[player]};
    private _wanted = _players select {!isNull _x && {_x isKindOf "CAManBase"} && {alive _x}};
    {
        if (!isNull _x) then {
            _x removeEventHandler ["HitPart",_x getVariable "STB_Visr_impact_handler"];
            _x setVariable ["STB_Visr_impact_handler",nil];
        };
    } forEach (STB_Visr_impact_observed - _wanted);
    {
        private _id = _x addEventHandler ["HitPart",{
            {
                _x params ["_unit","","_projectile","","_velocity","_parts","_ammo","","","","_direct"];
                if (_direct && {_unit getVariable ["TCP_VISR_ACTIVE",false]} && {headgear _unit != ""}
                    && {_parts findIf {toLower _x in ["head","hit_head","hithead","headgear","helmet","face_hub","hlava"]} >= 0}) exitWith {
                    private _class = _ammo param [4,""];
                    if (_class == "" && {!isNull _projectile}) then {_class = typeOf _projectile};
                    if (!isClass (configFile >> "CfgAmmo" >> _class)) exitWith {};
                    private _data = [_unit,headgear _unit,_class,vectorMagnitude _velocity];
                    if (local _unit) then {
                        ["STB_Visr_contact",_data] call CBA_fnc_localEvent;
                    } else {
                        ["STB_Visr_contact",_data,_unit] call CBA_fnc_targetEvent;
                    };
                };
            } forEach _this;
        }];
        _x setVariable ["STB_Visr_impact_handler",_id];
    } forEach (_wanted - STB_Visr_impact_observed);
    STB_Visr_impact_observed = _wanted;
};
call _watch;
[_watch,0.5] call CBA_fnc_addPerFrameHandler;
if (!hasInterface) exitWith {};
STB_Visr_impact_last = -1;
["STB_Visr_contact",{
    params ["_unit","_helmet","_class","_speed"];
    if (_unit != player || {_helmet != headgear player} || {!(call STB_Visr_fnc_damageReady)}
        || {CBA_missionTime - STB_Visr_impact_last <= 0.025}) exitWith {};
    private _cfg = configFile >> "CfgAmmo" >> _class;
    if (!isClass _cfg) exitWith {};
    private _reference = getNumber (_cfg >> "typicalSpeed");
    private _ratio = 1;
    if (_reference > 0 && {_speed > 0}) then {_ratio = 1 min (_speed / _reference)};
    // Game-scale tiers based on TCP ammunition, independent of medical damage.
    private _score = getNumber (_cfg >> "hit") * _ratio;
    private _level = 1 + ({_score >= _x} count [9,15]);
    if (_level < STB_Visr_damageMinimum) exitWith {};
    STB_Visr_impact_last = CBA_missionTime;
    [_level] call STB_Visr_fnc_damageHit;
}] call CBA_fnc_addEventHandler;
