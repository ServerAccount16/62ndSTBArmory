disableSerialization;

diag_log "STB_arsenal_map_patch: main menu monitor started";

while {true} do
{
   uiSleep 0.25;

   private _display = findDisplay 0;

   if (!isNull _display) then
   {
      private _aceArsenalButtons = allControls _display select {
         ctrlIDC _x isEqualTo 2502 || {
            ctrlClassName _x in ["ace_arsenal_mission", "TCP_ButtonArsenal_ACE"]
         }
      };

      {
         private _aceArsenalButton = _x;

         if !(_aceArsenalButton getVariable ["STB_arsenalMapPatch_hooked", false]) then
         {
            _aceArsenalButton setVariable ["STB_arsenalMapPatch_hooked", true];
            _aceArsenalButton ctrlSetEventHandler ["ButtonClick", "call STB_fnc_openSelectedArsenalMission;"];

            diag_log format [
               "STB_arsenal_map_patch: main menu monitor hooked control=%1 idc=%2 class=%3",
               _aceArsenalButton,
               ctrlIDC _aceArsenalButton,
               ctrlClassName _aceArsenalButton
            ];
         };
      } forEach _aceArsenalButtons;
   };
};
