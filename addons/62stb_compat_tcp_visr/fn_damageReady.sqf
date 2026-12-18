// Only helmet-sourced VISR can be disrupted. Facewear-only displays stay intact.
if (!hasInterface || {!STB_Visr_damageEnabled} || {!alive player} || {headgear player == ""}
    || {!(player getVariable ["TCP_VISR_ACTIVE",false])} || {player getVariable ["ACE_isUnconscious",false]}) exitWith {false};
private _source = uiNamespace getVariable ["TCP_VISR_SOURCE",[]];
!(_source isEqualType []) || {_source isEqualTo []} || {
    (_source param [2,-1]) == 605 && {(_source param [1,""]) == headgear player}
}
