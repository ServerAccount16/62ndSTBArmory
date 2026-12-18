class CfgPatches
{
    class STB_compat_tcp_m319
    {
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.18;
        requiredAddons[] = {"TCP_Weapons_Launchers_M319"};
        author = "62nd STB";
    };
};

class CfgFunctions
{
    class STB_M319
    {
        class Diagnostics
        {
            file = "\z\62stb\addons\62stb_compat_tcp_m319";
            class inspectSights {postInit = 1;};
        };
    };
};
