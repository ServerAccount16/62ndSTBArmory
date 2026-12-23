#define URBAN_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Urban, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Urban_Blue", "STB_H_ECH55D_Urban_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define URBAN_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Urban, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Urban"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\z\62stb\addons\62stb_equipment\data\urban\m43a_01_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\urban\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\urban\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\urban\thigh_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\urban\m43a_03_co.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Urban_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        URBAN_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\urban\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Urban_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        URBAN_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Urban_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\urban\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Urban: TCP_V_M43D_ODST_4_Black
    {
        URBAN_VEST;
    };
    class STB_V_M43D_ODST_4_Urban_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        URBAN_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Urban";
    };
    class STB_V_M43D_ODST_4_Urban_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        URBAN_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Urban";
    };

    class STB_U_Urban: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Urban)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\urban\shirt_co.paa"};
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Urban";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Urban";
        };
    };

    class STB_U_Urban_SlimSleeve: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Urban)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\urban\shirt_co.paa"};
        ace_arsenal_uniqueBase = "STB_U_Urban";
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Urban";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Urban_SlimSleeve";
        };
    };
