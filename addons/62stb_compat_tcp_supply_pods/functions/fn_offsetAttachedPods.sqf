// Called once after loading. The marker prevents failed/repeated menu calls from stacking offsets.
private _adjusted = 0;
private _firstAdjustment = [];
{
    private _pod = _x;
    private _carrier = attachedTo _pod;
    private _offset = getArray (configOf _pod >> "STB_pelicanPodOffset");
    if (!isNull _carrier && {count _offset isEqualTo 3} && {!(_pod getVariable ["STB_pelicanPodOffsetApplied", false])}) then {
        private _position = _carrier worldToModel (ASLToAGL getPosWorld _pod);
        private _targetPosition = _position vectorAdd _offset;
        _pod attachTo [_carrier, _targetPosition];
        _pod setVariable ["STB_pelicanPodOffsetApplied", true, true];
        _adjusted = _adjusted + 1;
        if (_firstAdjustment isEqualTo []) then {
            _firstAdjustment = [typeOf _carrier, typeOf _pod, _position, _targetPosition];
        };
    };
} forEach _this;

// One entry per load, not a polling loop. Useful when validating a different Pelican loader.
diag_log format ["STB supply pods: adjusted %1/%2 pods; first [carrier,pod,from,to]=%3", _adjusted, count _this, _firstAdjustment];
