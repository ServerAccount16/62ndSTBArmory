#define LUNAR_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Lunar, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Lunar_Blue", "STB_H_ECH55D_Lunar_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define LUNAR_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Lunar, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Lunar"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\z\62stb\addons\62stb_equipment\data\lunar\m43a_01_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\lunar\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\lunar\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\lunar\thigh_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\lunar\m43a_03_co.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Lunar_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        LUNAR_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\lunar\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Lunar_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        LUNAR_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Lunar_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\lunar\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Lunar: TCP_V_M43D_ODST_4_Black
    {
        LUNAR_VEST;
    };
    class STB_V_M43D_ODST_4_Lunar_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        LUNAR_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Lunar";
    };
    class STB_V_M43D_ODST_4_Lunar_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        LUNAR_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Lunar";
    };

    class STB_U_Lunar: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Lunar)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\lunar\shirt_co.paa"};
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Lunar";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Lunar";
        };
    };

    class STB_U_Lunar_SlimSleeve: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Lunar)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\lunar\shirt_co.paa"};
        ace_arsenal_uniqueBase = "STB_U_Lunar";
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Lunar";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Lunar_SlimSleeve";
        };
    };
