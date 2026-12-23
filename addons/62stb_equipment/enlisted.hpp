#define ENLISTED1_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Enlisted 1, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Enlisted1_Blue", "STB_H_ECH55D_Enlisted1_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define ENLISTED1_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Enlisted 1, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Enlisted1"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_01_CO.paa", \
        "\z\62stb\addons\62stb_equipment\data\shoulders_co.paa", \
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

#define ENLISTED2_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Enlisted 2, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Enlisted2_Blue", "STB_H_ECH55D_Enlisted2_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define ENLISTED2_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Enlisted 2, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Enlisted2"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_01_CO.paa", \
        "\z\62stb\addons\62stb_equipment\data\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\enlisted\m43d_2_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\thigh_co.paa", \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_03_CO.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Enlisted2_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        ENLISTED2_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_2_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Enlisted2_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        ENLISTED2_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Enlisted2_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_2_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Enlisted2: TCP_V_M43D_ODST_4_Black
    {
        ENLISTED2_VEST;
    };
    class STB_V_M43D_ODST_4_Enlisted2_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        ENLISTED2_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted2";
    };
    class STB_V_M43D_ODST_4_Enlisted2_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        ENLISTED2_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted2";
    };

#define ENLISTED3_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Enlisted 3, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Enlisted3_Blue", "STB_H_ECH55D_Enlisted3_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define ENLISTED3_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Enlisted 3, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Enlisted3"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_01_CO.paa", \
        "\z\62stb\addons\62stb_equipment\data\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\enlisted\m43d_3_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\thigh_co.paa", \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_03_CO.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Enlisted3_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        ENLISTED3_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_3_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Enlisted3_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        ENLISTED3_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Enlisted3_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_3_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Enlisted3: TCP_V_M43D_ODST_4_Black
    {
        ENLISTED3_VEST;
    };
    class STB_V_M43D_ODST_4_Enlisted3_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        ENLISTED3_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted3";
    };
    class STB_V_M43D_ODST_4_Enlisted3_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        ENLISTED3_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted3";
    };

#define ENLISTED4_HELMET \
    author = "62nd STB"; \
    displayName = "[62nd] ECH55/D (Enlisted 4, Blue Visor)"; \
    TCP_visrClasses[] = {"STB_H_ECH55D_Enlisted4_Blue", "STB_H_ECH55D_Enlisted4_Blue_DP"}

// TCP appends the assigned wrist device to baseEquipment on a gear change.
// Keep the parent GPS triggers and point each variant back to our vest.
#define ENLISTED4_VEST \
    author = "62nd STB"; \
    displayName = "[62nd] M43/D ODST (Enlisted 4, Gauntlets)"; \
    class TCP_equipmentTypes: TCP_equipmentTypes \
    { \
        baseEquipment = "STB_V_M43D_ODST_4_Enlisted4"; \
    }; \
    hiddenSelectionsTextures[] = { \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_01_CO.paa", \
        "\z\62stb\addons\62stb_equipment\data\shoulders_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\enlisted\m43d_4_co.paa", \
        "\z\62stb\addons\62stb_equipment\data\thigh_co.paa", \
        "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\Black\vest_M43A_03_CO.paa", \
        TCP_DECALS \
    }

    class STB_H_ECH55D_Enlisted4_Blue: TCP_H_Helmet_ECH55D_Black_Blue
    {
        ENLISTED4_HELMET;
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_4_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CO.paa",
            TCP_DECALS
        };
    };
    class STB_H_ECH55D_Enlisted4_Blue_DP: TCP_H_Helmet_ECH55D_Black_Blue_DP
    {
        ENLISTED4_HELMET;
        ace_arsenal_uniqueBase = "STB_H_ECH55D_Enlisted4_Blue";
        hiddenSelectionsTextures[] = {
            "\z\62stb\addons\62stb_equipment\data\enlisted\ech55d_4_co.paa",
            "\TCP\Characters\BLUFOR\UNSC\Marines\Headgear\helmet_ECH55D\data\camo\Blue\helmet_ECH55D_Visor_CA.paa",
            TCP_DECALS
        };
    };

    class STB_V_M43D_ODST_4_Enlisted4: TCP_V_M43D_ODST_4_Black
    {
        ENLISTED4_VEST;
    };
    class STB_V_M43D_ODST_4_Enlisted4_UGPS: TCP_V_M43D_ODST_4_Black_UGPS
    {
        ENLISTED4_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted4";
    };
    class STB_V_M43D_ODST_4_Enlisted4_TACPAD: TCP_V_M43D_ODST_4_Black_TACPAD
    {
        ENLISTED4_VEST;
        ace_arsenal_uniqueBase = "STB_V_M43D_ODST_4_Enlisted4";
    };
