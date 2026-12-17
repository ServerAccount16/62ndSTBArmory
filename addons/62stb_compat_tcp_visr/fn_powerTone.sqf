params ["_down"];
if (STB_Visr_powerVolume <= 0) exitWith {};
private _file = ["powerUp","powerDown"] select _down;
playSoundUI [format ["\z\62stb\addons\62stb_compat_tcp_visr\ui\%1.ogg",_file],STB_Visr_powerVolume,1];
