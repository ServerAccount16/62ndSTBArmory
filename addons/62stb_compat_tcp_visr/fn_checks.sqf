/* The server serializes checks per group. Freeze the audience by unit, never by
   position alone: a replacement cannot inherit a departed player's answer.
   -1 unavailable, 0 received/pending, 1 ready, 2 standby, 3 unable. */
if (isServer) then {
    ["STB_Visr_request",{
        params ["_caller","_id","_answer",["_test",0]];
        if (isNull _caller || {!isPlayer _caller} || {!alive _caller}) exitWith {};
        private _group = group _caller;
        private _check = _group getVariable ["STB_Visr_serverCheck",[]];
        private _running = _check isNotEqualTo [] && {serverTime < (_check select 1)}
            && {alive (_check select 2)} && {group (_check select 2) == _group};
        if (_id == -1) then {
            if (_caller getVariable ["ACE_isUnconscious",false]) exitWith {};
            if (_running) exitWith {
                ["STB_Visr_notice",[_group,"CHECK ALREADY ACTIVE"],_caller] call CBA_fnc_targetEvent;
            };
            private _order = [_group] call STB_Visr_fnc_roster;
            private _seat = _order find _caller;
            if !(_seat in [0,4]) exitWith {
                ["STB_Visr_notice",[_group,"CHECK REQUIRES SLOT 01 OR 05"],_caller] call CBA_fnc_targetEvent;
            };
            private _scope = (_order select [_seat,8-_seat]) select {alive _x};
            private _players = _scope select {isPlayer _x};
            // A saved client preference must never simulate replies in a human squad.
            private _bots = [];
            if (_test in [1,2] && {({isPlayer _x} count units _group) == 1}) then {
                _bots = _scope select {!isPlayer _x};
            };
            private _audience = _players + _bots;
            private _serial = (missionNamespace getVariable ["STB_Visr_serial",0]) + 1;
            STB_Visr_serial = _serial;
            _check = [_serial,serverTime+20,_caller,_audience,_audience apply {[-1,0] select (_x in _bots)},_seat,_bots];
            _group setVariable ["STB_Visr_serverCheck",_check];
            ["STB_Visr_invite",[_group,_check],_players] call CBA_fnc_targetEvent;
            // Let both pulses finish. Mixed cycles through ready, standby, unable and silence.
            {
                private _reply = if (_test == 1) then {1} else {[1,2,3,0] select (_forEachIndex mod 4)};
                if (_reply != 0) then {
                    [{
                        params ["_team","_serial","_bot","_reply"];
                        private _session = _team getVariable ["STB_Visr_serverCheck",[]];
                        if (_session isEqualTo [] || {_serial != (_session select 0)}) exitWith {};
                        _session params ["","_expiry","_lead","_members","_states"];
                        if (serverTime >= _expiry || {!alive _lead} || {!isPlayer _lead} || {group _lead != _team}
                            || {!alive _bot} || {isPlayer _bot} || {group _bot != _team}
                            || {_bot getVariable ["ACE_isUnconscious",false]} || {({isPlayer _x} count units _team) != 1}) exitWith {};
                        private _i = _members find _bot;
                        if (_i < 0) exitWith {};
                        _states set [_i,_reply];
                        _team setVariable ["STB_Visr_serverCheck",_session];
                        ["STB_Visr_answers",[_team,_serial,_states],_lead] call CBA_fnc_targetEvent;
                    },[_group,_serial,_x,_reply],3 + 0.85*_forEachIndex] call CBA_fnc_waitAndExecute;
                };
            } forEach _bots;
        } else {
            if (!_running || {_id != (_check select 0)} || {!(_answer in [0,1,2,3])}) exitWith {};
            _check params ["","","","_audience","_answers","","_bots"];
            if (_caller in _bots) exitWith {};
            private _index = _audience find _caller;
            if (_index < 0 || {_answer > 0 && {_caller getVariable ["ACE_isUnconscious",false]}}) exitWith {};
            private _previous = _answers select _index;
            if (_answer == _previous || {_answer == 0 && {_previous != -1}}) exitWith {};
            _answers set [_index,_answer];
            _check set [4,_answers];
            _group setVariable ["STB_Visr_serverCheck",_check];
            private _targets = (_audience - _bots) select {alive _x && {isPlayer _x} && {group _x == _group}};
            ["STB_Visr_answers",[_group,_id,_answers],_targets] call CBA_fnc_targetEvent;
        };
    }] call CBA_fnc_addEventHandler;
};
if (!hasInterface) exitWith {};
STB_Visr_check = [];
["STB_Visr_notice",{
    params ["_group","_message"];
    if (_group == group player) then {STB_Visr_notice = [_message,diag_tickTime+3]};
}] call CBA_fnc_addEventHandler;
["STB_Visr_invite",{
    params ["_group","_check"];
    _check params ["_id","_end","_caller","_audience"];
    if (group player != _group || {!(player in _audience)} || {serverTime >= _end}
        || {!(player getVariable ["TCP_VISR_ACTIVE",false])} || {STB_Visr_mode in [0,6]}) exitWith {};
    STB_Visr_check = +_check;
    STB_Visr_checkGroup = _group;
    STB_Visr_checkStart = diag_tickTime;
    // Defer the host's own delivery receipt until all invites have been sent.
    [{
        params ["_recipient","_serial"];
        ["STB_Visr_request",[_recipient,_serial,0]] call CBA_fnc_serverEvent;
    },[player,_id]] call CBA_fnc_execNextFrame;
}] call CBA_fnc_addEventHandler;
["STB_Visr_answers",{
    params ["_group","_id","_answers"];
    if (_group == group player && {STB_Visr_check isNotEqualTo []} && {_id == (STB_Visr_check select 0)}) then {
        STB_Visr_check set [4,+_answers];
    };
}] call CBA_fnc_addEventHandler;
