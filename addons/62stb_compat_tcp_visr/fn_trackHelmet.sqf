// Stay subscribed while the HUD is off. Class comparisons alone miss a quick
// removal and re-equip of the same item between sync ticks.
if (STB_Visr_wearer isEqualTo player && {!isNull player}) exitWith {
    // Also cover scripted loadouts where no slot notification was observed.
    if (STB_Visr_bootedGear isNotEqualTo [] && {
        headgear player != (STB_Visr_bootedGear select 0) ||
        {count STB_Visr_bootedGear == 2 && {goggles player != (STB_Visr_bootedGear select 1)}}
    }) then {STB_Visr_bootedGear = []};
};
if (!isNull STB_Visr_wearer) then {
    STB_Visr_wearer removeEventHandler ["SlotItemChanged",STB_Visr_slotHandler];
};
STB_Visr_wearer = player;
STB_Visr_bootedGear = [];
STB_Visr_wasActive = false;
if (isNull player) exitWith {};
STB_Visr_slotHandler = player addEventHandler ["SlotItemChanged",{
    params ["_unit","","_slot","_assigned"];
    if (_unit != player || {_assigned}) exitWith {};
    if (_slot == 605 || {_slot == 603 && {count STB_Visr_bootedGear == 2}}) then {
        STB_Visr_systemGear = [];
        STB_Visr_rebootEnd = 0;
        STB_Visr_bootedGear = [];
        call STB_Visr_fnc_stopBoot;
    };
}];
