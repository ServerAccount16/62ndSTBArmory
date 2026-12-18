class CfgPatches
{
    class STB_compat_tcp_m319
    {
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.18;
        requiredAddons[] = {"TCP_Weapons_Launchers_M319", "cba_xeh"};
        author = "62nd STB";
    };
};

class CfgWeapons
{
    class Rifle_Base_F;
    class TCP_launch_M319: Rifle_Base_F
    {
        // Retain TCP's op_look and use its working eye at every range.
        discreteDistance[] = {50, 75, 100, 150, 200, 300, 400};
        discreteDistanceInitIndex = 2;
        discreteDistanceCameraPoint[] = {
            "op_eye_100", "op_eye_100", "op_eye_100", "op_eye_100",
            "op_eye_100", "op_eye_100", "op_eye_100"
        };
    };
};

class CfgFunctions
{
    class STB_M319
    {
        class Zeroing
        {
            file = "\z\62stb\addons\62stb_compat_tcp_m319";
            class adjustElevation {};
        };
    };
};

// Keep TCP's weapon-level release-to-detonate handler intact.
class Extended_FiredMan_EventHandlers
{
    class CAManBase
    {
        class STB_M319
        {
            firedMan = "if ((_this select 1) == 'TCP_launch_M319') then {_this call STB_M319_fnc_adjustElevation}";
        };
    };
};
