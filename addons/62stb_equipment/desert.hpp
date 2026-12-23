#define DESERT_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Desert, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Desert_Blue", "STB_H_ECH55D_Desert_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define DESERT_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Desert, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Desert"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\z\62stb\addons\62stb_equipment\data\desert\m43a_01_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\desert\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\desert\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\desert\thigh_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\desert\m43a_03_co.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Desert_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        DESERT_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\desert\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Desert_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        DESERT_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Desert_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\desert\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Desert: TCP_V_M43D_ODST_4_Black
    {
        DESERT_VEST;
    };
    class STB_V_M43D_ODST_4_Desert_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        DESERT_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Desert";
    };
    class STB_V_M43D_ODST_4_Desert_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        DESERT_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Desert";
    };

    class STB_U_Desert: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Desert)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\desert\shirt_co.paa"};
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Desert";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Desert";
        };
    };

    class STB_U_Desert_SlimSleeve: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Desert)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\desert\shirt_co.paa"};
        ace_arsenal_uniqueBase = "STB_U_Desert";
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Desert";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Desert_SlimSleeve";
        };
    };
