#define ENLISTED1_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Enlisted, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Enlisted1_Blue", "STB_H_ECH55D_Enlisted1_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define ENLISTED1_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Enlisted, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Enlisted1"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_01_CO.paa", \
        "\z\62stb\addons\62stb_equipment\data\enlisted\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\enlisted\m43d_1_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\thigh_co.paa", \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_03_CO.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Enlisted1_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        ENLISTED1_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_1_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Enlisted1_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        ENLISTED1_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Enlisted1_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_1_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Enlisted1: TCP_V_M43D_ODST_4_Black
    {
        ENLISTED1_VEST;
    };
    class STB_V_M43D_ODST_4_Enlisted1_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        ENLISTED1_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted1";
    };
    class STB_V_M43D_ODST_4_Enlisted1_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        ENLISTED1_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted1";
    };
