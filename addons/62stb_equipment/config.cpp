class CfgPatches
{
    class STB_equipment
    {
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {
            "TCP_Characters_BLUFOR_UNSC_Marines_Headgear_helmet_ECH55D",
            "TCP_Characters_BLUFOR_UNSC_Marines_Vests_M43D",
            "TCP_Characters_BLUFOR_UNSC_Army_Vests_M43A"
        };
        units[] = {};
        weapons[] = {"STB_H_ECH55D_Crimson_Blue", "STB_V_M43D_ODST_4_Crimson"};
    };
};

#define TCP_DECALS "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\white\vest_M43_DecalSheet_CA.paa"
#define CRIMSON_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55D (Crimson, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Crimson_Blue", "STB_H_ECH55D_Crimson_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define CRIMSON_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43D ODST (Crimson)"; \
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
};
