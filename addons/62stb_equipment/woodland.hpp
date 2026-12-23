#define WL08_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Woodland, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Woodland08_Blue", "STB_H_ECH55D_Woodland08_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define WL08_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Woodland, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Woodland08"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\z\62stb\addons\62stb_equipment\data\woodland\08\m43a_01_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\woodland\08\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\woodland\08\m43d_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\woodland\08\thigh_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\woodland\08\m43a_03_co.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Woodland08_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        WL08_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\woodland\08\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Woodland08_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        WL08_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Woodland08_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\woodland\08\ech55d_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Woodland08: TCP_V_M43D_ODST_4_Black
    {
        WL08_VEST;
    };
    class STB_V_M43D_ODST_4_Woodland08_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        WL08_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Woodland08";
    };
    class STB_V_M43D_ODST_4_Woodland08_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        WL08_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Woodland08";
    };

    class TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Base;
    class TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Base
    {
        class ItemInfo;
        class TCP_equipmentTypes;
    };
    class STB_U_Woodland08: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Woodland)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\woodland\08\shirt_co.paa"};
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Woodland08";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Woodland08";
        };
    };

    class TCP_U_B_CBUU_TacShirt_SlimSleeve_Gloves_Kneepads_Base;
    class TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve: TCP_U_B_CBUU_TacShirt_SlimSleeve_Gloves_Kneepads_Base
    {
        class ItemInfo;
        class TCP_equipmentTypes;
    };
    class STB_U_Woodland08_SlimSleeve: TCP_U_B_CBUU_TacShirt_Full_Gloves_Kneepads_Black_SlimSleeve
    {
        author = "62nd STB";
        displayName = "[62nd] CBUU Tac-Shirt (Woodland)";
        hiddenSelectionsTextures[] = {"\z\62stb\addons\62stb_equipment\data\woodland\08\shirt_co.paa"};
        ace_arsenal_uniqueBase = "STB_U_Woodland08";
        class TCP_equipmentTypes: TCP_equipmentTypes
        {
            baseEquipment = "STB_U_Woodland08";
        };
        class ItemInfo: ItemInfo
        {
            uniformClass = "STB_B_Woodland08_SlimSleeve";
        };
    };
