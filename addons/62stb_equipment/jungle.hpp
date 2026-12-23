#define JUNGLE_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Jungle, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Jungle_Blue", "STB_H_ECH55D_Jungle_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define JUNGLE_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Jungle, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Jungle"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\z\62stb\addons\62stb_equipment\data\jungle\m43a_01_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\jungle\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\jungle\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\jungle\thigh_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\jungle\m43a_03_co.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Jungle_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        JUNGLE_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\jungle\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Jungle_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        JUNGLE_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Jungle_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\jungle\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Jungle: TCP_V_M43D_ODST_4_Black
    {
        JUNGLE_VEST;
    };
    class STB_V_M43D_ODST_4_Jungle_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        JUNGLE_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Jungle";
    };
    class STB_V_M43D_ODST_4_Jungle_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        JUNGLE_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Jungle";
    };

    class STB_U_Jungle: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Jungle)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\jungle\shirt_co.paa"};
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Jungle";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Jungle";
        };
    };

    class STB_U_Jungle_SlimSleeve: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Jungle)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\jungle\shirt_co.paa"};
        ace_arsenal_uniqueBase = "STB_U_Jungle";
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Jungle";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Jungle_SlimSleeve";
        };
    };
