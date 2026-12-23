#define ARCTIC_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Arctic, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Arctic_Blue", "STB_H_ECH55D_Arctic_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define ARCTIC_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Arctic, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Arctic"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\z\62stb\addons\62stb_equipment\data\arctic\m43a_01_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arctic\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arctic\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arctic\thigh_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arctic\m43a_03_co.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Arctic_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        ARCTIC_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arctic\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Arctic_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        ARCTIC_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Arctic_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arctic\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Arctic: TCP_V_M43D_ODST_4_Black
    {
        ARCTIC_VEST;
    };
    class STB_V_M43D_ODST_4_Arctic_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        ARCTIC_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Arctic";
    };
    class STB_V_M43D_ODST_4_Arctic_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        ARCTIC_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Arctic";
    };

    class STB_U_Arctic: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Arctic)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\arctic\shirt_co.paa"};
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Arctic";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Arctic";
        };
    };

    class STB_U_Arctic_SlimSleeve: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Arctic)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\arctic\shirt_co.paa"};
        ace_arsenal_uniqueBase = "STB_U_Arctic";
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Arctic";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Arctic_SlimSleeve";
        };
    };
