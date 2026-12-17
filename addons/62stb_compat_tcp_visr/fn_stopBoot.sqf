// Clear only the local overlay. Never toggle TCP from cleanup or a gear event.
if (STB_Visr_bootHandler < 0) exitWith {};
[STB_Visr_bootHandler] call CBA_fnc_removePerFrameHandler;
STB_Visr_bootHandler = -1;
STB_Visr_handoff = false;
STB_Visr_bootLayer cutText ["","PLAIN",0];
