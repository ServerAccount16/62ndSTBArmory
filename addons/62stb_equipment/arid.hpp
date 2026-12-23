#define ARID_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Arid, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Arid_Blue", "STB_H_ECH55D_Arid_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define ARID_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Arid, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Arid"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\z\62stb\addons\62stb_equipment\data\arid\m43a_01_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arid\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arid\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arid\thigh_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\arid\m43a_03_co.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Arid_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        ARID_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arid\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Arid_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        ARID_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Arid_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\arid\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Arid: TCP_V_M43D_ODST_4_Black
    {
        ARID_VEST;
    };
    class STB_V_M43D_ODST_4_Arid_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        ARID_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Arid";
    };
    class STB_V_M43D_ODST_4_Arid_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        ARID_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Arid";
    };

    class STB_U_Arid: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Arid)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\arid\shirt_co.paa"};
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Arid";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Arid";
        };
    };

    class STB_U_Arid_SlimSleeve: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Arid)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\arid\shirt_co.paa"};
        ace_arsenal_uniqueBase = "STB_U_Arid";
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Arid";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Arid_SlimSleeve";
        };
    };
