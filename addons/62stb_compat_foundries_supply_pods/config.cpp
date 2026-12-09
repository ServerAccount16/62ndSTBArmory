// Foundries has its own Pelican menu loader; the OPTRE function override does not cover it.
class CfgPatches
{
    class STB_compat_foundries_supply_pods
    {
        name = "62nd STB - Foundries Supply Pod Offset";
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {"STB_compat_tcp_supply_pods", "Splits_Functions"};
        skipWhenMissingDependencies = 1;
        units[] = {};
        weapons[] = {};
    };
};

class CfgFunctions
{
    class Splits
    {
        class PelicanMagLiftSystem
        {
            class PelicanLoadSupplyPodsMenuLoad
            {
                file = "\z\62stb\addons\62stb_compat_foundries_supply_pods\functions\fn_menuLoad.sqf";
            };
        };
    };
};
