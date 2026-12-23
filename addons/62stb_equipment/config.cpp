class CfgPatches
{
    class STB_equipment
    {
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {
            "TCP_Characters_BLUFOR_UNSC_Army_Uniforms_CBUU",
            "TCP_Characters_BLUFOR_UNSC_Marines_Headgear_helmet_ECH55D",
            "TCP_Characters_BLUFOR_UNSC_Marines_Vests_M43D",
            "TCP_Characters_BLUFOR_UNSC_Army_Vests_M43A"
        };
        units[] = {};
        weapons[] = {
            "STB_H_ECH55D_Crimson_Blue",
            "STB_V_M43D_ODST_4_Crimson",
            "STB_H_ECH55D_Corpsman_Blue",
            "STB_V_M43D_ODST_4_Corpsman",
            "STB_H_ECH55D_Enlisted1_Blue",
            "STB_V_M43D_ODST_4_Enlisted1",
            "STB_H_ECH55D_Enlisted2_Blue",
            "STB_V_M43D_ODST_4_Enlisted2",
            "STB_H_ECH55D_Enlisted3_Blue",
            "STB_V_M43D_ODST_4_Enlisted3",
            "STB_H_ECH55D_Enlisted4_Blue",
            "STB_V_M43D_ODST_4_Enlisted4",
            "STB_H_ECH55D_Woodland08_Blue",
            "STB_V_M43D_ODST_4_Woodland08",
            "STB_U_Woodland08",
            "STB_H_ECH55D_Arid_Blue",
            "STB_V_M43D_ODST_4_Arid",
            "STB_U_Arid",
            "STB_H_ECH55D_Arctic_Blue",
            "STB_V_M43D_ODST_4_Arctic",
            "STB_U_Arctic",
            "STB_H_ECH55D_Urban_Blue",
            "STB_V_M43D_ODST_4_Urban",
            "STB_U_Urban",
            "STB_H_ECH55D_Jungle_Blue",
            "STB_V_M43D_ODST_4_Jungle",
            "STB_U_Jungle",
            "STB_H_ECH55D_Lunar_Blue",
            "STB_V_M43D_ODST_4_Lunar",
            "STB_U_Lunar",
            "STB_H_ECH55D_Desert_Blue",
            "STB_V_M43D_ODST_4_Desert",
            "STB_U_Desert"
        };
    };
};

#define TCP_DECALS "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\white\vest_M43_DecalSheet_CA.paa"
#define CRIMSON_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (NCO, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Crimson_Blue", "STB_H_ECH55D_Crimson_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define CRIMSON_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (NCO, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Crimson"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_01_CO.paa", \
        "\z\62stb\addons\62stb_equipment\data\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\thigh_co.paa", \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_03_CO.paa", \
        TCP_DECALS \
    }

class CfgVehicles
{
    class TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black;
    class STB_B_Woodland08: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        uniformClass = "STB_U_Woodland08";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\woodland\08\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\woodland\08\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve;
    class STB_B_Woodland08_SlimSleeve: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        uniformClass = "STB_U_Woodland08_SlimSleeve";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\woodland\08\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\woodland\08\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Arid: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        uniformClass = "STB_U_Arid";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arid\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\arid\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Arid_SlimSleeve: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        uniformClass = "STB_U_Arid_SlimSleeve";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arid\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\arid\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Arctic: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        uniformClass = "STB_U_Arctic";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arctic\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\arctic\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Arctic_SlimSleeve: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        uniformClass = "STB_U_Arctic_SlimSleeve";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arctic\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\arctic\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Urban: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        uniformClass = "STB_U_Urban";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\urban\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\urban\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Urban_SlimSleeve: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        uniformClass = "STB_U_Urban_SlimSleeve";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\urban\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\urban\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Jungle: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        uniformClass = "STB_U_Jungle";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\jungle\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\jungle\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Jungle_SlimSleeve: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        uniformClass = "STB_U_Jungle_SlimSleeve";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\jungle\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\jungle\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Lunar: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        uniformClass = "STB_U_Lunar";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\lunar\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\lunar\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Lunar_SlimSleeve: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        uniformClass = "STB_U_Lunar_SlimSleeve";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\lunar\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\lunar\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Desert: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        uniformClass = "STB_U_Desert";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\desert\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\desert\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
    class STB_B_Desert_SlimSleeve: TCP_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        uniformClass = "STB_U_Desert_SlimSleeve";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\desert\shirt_co.paa",
            "\z\62stb\addons\62stb_equipment\data\desert\pants_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
        };
    };
};

class CfgWeapons
{
    class TCP_H_Helmet_ECH55D_Black_Blue;
    class TCP_H_Helmet_ECH55D_Black_Blue_DP;
    class STB_H_ECH55D_Crimson_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        CRIMSON_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Crimson_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        CRIMSON_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Crimson_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class TCP_V_M43D_ODST_4_Base;
    class TCP_V_M43D_ODST_4_Base_UGPS;
    class TCP_V_M43D_ODST_4_Base_TACPAD;
    class TCP_V_M43D_ODST_4_Black: TCP_V_M43D_ODST_4_Base
    {
        class TCP_equipmentTypes;
    };
    class TCP_V_M43D_ODST_4_Black_UGPS: TCP_V_M43D_ODST_4_Base_UGPS
    {
        class TCP_equipmentTypes;
    };
    class TCP_V_M43D_ODST_4_Black_TACPAD: TCP_V_M43D_ODST_4_Base_TACPAD
    {
        class TCP_equipmentTypes;
    };
    class STB_V_M43D_ODST_4_Crimson: TCP_V_M43D_ODST_4_Black
    {
        CRIMSON_VEST;
    };
    class STB_V_M43D_ODST_4_Crimson_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        CRIMSON_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Crimson";
    };
    class STB_V_M43D_ODST_4_Crimson_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        CRIMSON_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Crimson";
    };
    #include "corpsman.hpp"
    #include "enlisted.hpp"
    #include "woodland.hpp"
    #include "arid.hpp"
    #include "arctic.hpp"
    #include "urban.hpp"
    #include "jungle.hpp"
    #include "lunar.hpp"
    #include "desert.hpp"
};
