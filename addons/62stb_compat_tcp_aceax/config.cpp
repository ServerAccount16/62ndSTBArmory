class CfgPatches
{
    class STB_compat_tcp_aceax
    {
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {
            "STB_equipment", "aceax_main",
            "TCP_Compat_ACEAX_Characters_BLUFOR_UNSC_Marines_Headgear_helmet_ECH55D",
            "TCP_Compat_ACEAX_Characters_BLUFOR_UNSC_Marines_Vests_M43D",
            "TCP_Compat_ACEAX_Characters_BLUFOR_UNSC_Army_Uniforms_CBUU"
        };
        skipWhenMissingDependencies = 1;
        units[] = {};
        weapons[] = {
            #include "items.hpp"
        };
    };
};

// Keep the original items usable without ACEAX. Only alternate cuts and layouts
// are defined here. The original blue visor, ODST 4 and full TacShirt are mapped too.
#include "variants.hpp"
class CfgVehicles
{
    #include "bodies.hpp"
};
class CfgWeapons
{
    #include "helmets.hpp"
    #include "vests.hpp"
    #include "uniforms.hpp"
};

// TCP already supplies camo = "Black" on the ECH55D and M43D gear infos.
// Expose it alongside the unit finishes without replacing stock items.
class XtdGearModels
{
    class TCP_CamoFabric;
    class CfgWeapons
    {
        class TCP_H_Helmet_ECH55D
        {
            options[] = {"camo","visor"};
            STB_FINISHES
        };
        class TCP_V_M43D
        {
            options[] = {"camo","belt","collar","shoulders","legs","arms"};
            STB_FINISHES
        };
        // TCP's T-shirt inherits this same camo selector.
        class TCP_U_B_CBUU
        {
            class camo: TCP_CamoFabric
            {
                values[] += {"STB_Dusk","STB_Arid","STB_Arctic","STB_Urban","STB_Jungle","STB_Lunar","STB_Desert"};
                STB_CAMO_LABELS
            };
        };
    };
};

class XtdGearInfos
{
    class CfgWeapons
    {
        #include "gear.hpp"
    };
};
