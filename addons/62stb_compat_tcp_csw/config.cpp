class CfgPatches
{
    class STB_compat_tcp_csw
    {
        units[] = {};
        weapons[] = {};
        requiredAddons[] = {
            "OPTRE_UNSC_Units_Backpacks_Gunbags",
            "OPTRE_Weapons_Turrets",
            "OPTRE_Weapons_Turrets_AIE_486H_Static_MMG",
            "OPTRE_Weapons_Turrets_M247a1_Static_MMG",
            "OPTRE_Weapons_Turrets_M460AGL",
            "TCP_Characters_BLUFOR_UNSC_Marines_Backpacks_EM39_MLBE_Hardcase"
        };
        author = "62nd STB";
    };
};

// Match TCP_B_EM39_MLBE_Hardcase_Patrol_Black, leaving the roll hidden.
// 140 load units = 14 lb (6.35 kg). Use the model materials instead of OPTRE decals.
#define PATROL_MODEL \
    hiddenSelectionsMaterials[] = {}; \
    model = "\TCP\Characters\BLUFOR\UNSC\Marines\Backpacks\EM39_MLBE_Hardcase\EM39_MLBE_Hardcase_Patrol.p3d"; \
    hiddenSelections[] = {"camo", "camo1", "roll"}; \
    hiddenSelectionsTextures[] = { \
        "\TCP\Characters\BLUFOR\UNSC\Marines\Backpacks\EM39_MLBE_Hardcase\data\camo\Black\EM39_MLBE_Hardcase_CO.paa", \
        "\TCP\characters\BLUFOR\UNSC\Army\Backpacks\Pouches\data\camo\Black\Pouches_CO.paa" \
    }

#define PATROL_HARDCASE \
    maximumLoad = 140; \
    PATROL_MODEL

class CfgVehicles
{
    class OPTRE_Turret_Bag_Deployment_Base;
    class OPTRE_Tripod_Bag_Deployment_Base;

    // Folded components retain their original storage and assembly requirements.
    class OPTRE_AU_44_Mortar_Bag_Weapon: OPTRE_Turret_Bag_Deployment_Base
    {
        PATROL_MODEL;
    };

    class OPTRE_AU_44_Mortar_Bag_Support: OPTRE_Tripod_Bag_Deployment_Base
    {
        PATROL_MODEL;
    };

    class OPTRE_AIE_486H_Bag_Weapon: OPTRE_Turret_Bag_Deployment_Base
    {
        PATROL_MODEL;
    };

    class OPTRE_AIE_486HS_Bag_Weapon: OPTRE_AIE_486H_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_AIE_486H_Bag_Weapon_Innie: OPTRE_AIE_486H_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_M247A1_Bag_Weapon: OPTRE_Turret_Bag_Deployment_Base
    {
        PATROL_MODEL;
    };

    class OPTRE_M247A1_Bag_Weapon_Innie: OPTRE_M247A1_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_M250_Bag_Weapon: OPTRE_M247A1_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_M460_AGL_Bag_Weapon: OPTRE_Turret_Bag_Deployment_Base
    {
        PATROL_MODEL;
    };

    class OPTRE_M460_AGL_Bag_Innie_Weapon: OPTRE_M460_AGL_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_M460_AGL_Bag_DME_Weapon: OPTRE_M460_AGL_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_M460_AGL_Low_Bag_Weapon;
    class OPTRE_M460_AGL_Low_Bag_Innie_Weapon: OPTRE_M460_AGL_Low_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_M460_AGL_Low_Bag_DME_Weapon: OPTRE_M460_AGL_Low_Bag_Weapon
    {
        PATROL_MODEL;
    };

    class OPTRE_AU_44_Mortar_Bag_Weapon_Spartan: OPTRE_AU_44_Mortar_Bag_Weapon
    {
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\au44\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\au44\patch.rvmat"};
    };

    class OPTRE_AU_44_Mortar_Bag_Support_Spartan: OPTRE_AU_44_Mortar_Bag_Support
    {
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\tripodbag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\au44\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\tripodbag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\au44\patch.rvmat"};
    };

    class OPTRE_AU_44_Mortar_Bag_Weapon_Single: OPTRE_AU_44_Mortar_Bag_Weapon
    {
        PATROL_HARDCASE;
    };

    class OPTRE_M37_HMG_Bag_Weapon_Single: OPTRE_Turret_Bag_Deployment_Base
    {
        PATROL_HARDCASE;
    };

    class OPTRE_M247H_Tripod_bag: OPTRE_Tripod_Bag_Deployment_Base
    {
        PATROL_HARDCASE;
    };

    class OPTRE_M247T_Tripod_bag: OPTRE_M247H_Tripod_bag
    {
        PATROL_HARDCASE;
    };

    class OPTRE_M20_Universal_Tripod_Bag_Support: OPTRE_Tripod_Bag_Deployment_Base
    {
        PATROL_HARDCASE;
    };

    class OPTRE_AIE_486H_Bag_Weapon_Single: OPTRE_AIE_486H_Bag_Weapon
    {
        PATROL_HARDCASE;
    };

    class OPTRE_AIE_486HS_Bag_Weapon_Single: OPTRE_AIE_486H_Bag_Weapon_Single
    {
        PATROL_HARDCASE;
    };

    class OPTRE_AIE_486HS_Bag_Weapon_Low_Single: OPTRE_AIE_486HS_Bag_Weapon_Single
    {
        PATROL_HARDCASE;
    };

    class OPTRE_M247A1_Bag_Weapon_UNSC_Single: OPTRE_Turret_Bag_Deployment_Base
    {
        PATROL_HARDCASE;
    };

    class OPTRE_M250_Bag_Weapon_UNSC_Single: OPTRE_M247A1_Bag_Weapon_UNSC_Single
    {
        PATROL_HARDCASE;
    };

    class OPTRE_M460_AGL_Bag_Weapon_Single: OPTRE_M460_AGL_Bag_Weapon
    {
        PATROL_HARDCASE;
    };

    // Spartan children already supply their own models. Preserve the OPTRE
    // capacity and decal settings they previously inherited from regular bags.
    class OPTRE_AU_44_Mortar_Bag_Weapon_Single_Spartan: OPTRE_AU_44_Mortar_Bag_Weapon_Single
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\au44\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\au44\patch.rvmat"};
    };

    class OPTRE_M37_HMG_Bag_Weapon_Single_Spartan: OPTRE_M37_HMG_Bag_Weapon_Single
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m37\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m37\patch.rvmat"};
    };

    class OPTRE_M247H_Tripod_Spartan_bag: OPTRE_M247H_Tripod_bag
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\tripodbag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m247H\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\tripodbag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m247H\patch.rvmat"};
    };

    class OPTRE_M247T_Tripod_Spartan_bag: OPTRE_M247T_Tripod_bag
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\tripodbag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m247T\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\tripodbag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m247T\patch.rvmat"};
    };

    class OPTRE_AIE_486H_Bag_Weapon_Single_Spartan: OPTRE_AIE_486H_Bag_Weapon_Single
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\aie\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\aie\patch.rvmat"};
    };

    class OPTRE_M247A1_Bag_Weapon_UNSC_Single_Spartan: OPTRE_M247A1_Bag_Weapon_UNSC_Single
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m247a1\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m247a1\patch.rvmat"};
    };

    class OPTRE_M250_Bag_Weapon_UNSC_Single_Spartan: OPTRE_M250_Bag_Weapon_UNSC_Single
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m250\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\m250\patch.rvmat"};
    };

    class OPTRE_M460_AGL_Bag_Weapon_Single_Spartan: OPTRE_M460_AGL_Bag_Weapon_Single
    {
        maximumLoad = 0;
        hiddenSelections[] = {"camobag", "camodecal"};
        hiddenSelectionsTextures[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag_co.paa", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\M460AGL\patch_co.paa"};
        hiddenSelectionsMaterials[] = {"\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\TurretBag.rvmat", "\OPTRE_Weapons_Turrets\Backpacks\Gunbags\data\decals\M460AGL\patch.rvmat"};
    };
};
