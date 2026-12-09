// Visual-only adapter: keep OPTRE inheritance and all STB cargo/gameplay settings.
// Remove this addon to restore the original STB pod appearance.
#define TCP_POD_TEXTURE "\TCP\Weapons\AmmoBoxes\Pod_01\data\camo\default\Pod_01_CO.paa"

class CfgPatches
{
    class STB_compat_tcp_supply_pods
    {
        name = "62nd STB - TCP Supply Pod Visuals";
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {"STB_supplies", "TCP_Weapons_AmmoBoxes_Pod_01", "OPTRE_FunctionsLibrary"};
        units[] = {};
        weapons[] = {};
    };
};

class CfgVehicles
{
    class OPTRE_Ammo_SupplyPod_Empty;
    class STB_62nd_SupplyPod_Empty: OPTRE_Ammo_SupplyPod_Empty
    {
        // Additional Pelican-local offset in meters: right, forward, up.
        STB_pelicanPodOffset[] = {0,0,-1.5};
        model = "\TCP\Weapons\AmmoBoxes\Pod_01\Pod_01.p3d";
        hiddenSelections[] = {"camo"};
        hiddenSelectionsTextures[] = {TCP_POD_TEXTURE};
        editorPreview = "\TCP\EditorPreviews\data\CfgVehicles\Land_TCP_Pod_01_Empty.jpg";
    };

    // Explicit overrides prevent variant-specific OPTRE textures from surviving.
    class STB_62nd_SupplyPod_Munitions: STB_62nd_SupplyPod_Empty
    {
        hiddenSelectionsTextures[] = {TCP_POD_TEXTURE};
    };
    class STB_62nd_SupplyPod_HeavyMunitions: STB_62nd_SupplyPod_Empty
    {
        hiddenSelectionsTextures[] = {TCP_POD_TEXTURE};
    };
    class STB_62nd_SupplyPod_Medical: STB_62nd_SupplyPod_Empty
    {
        hiddenSelectionsTextures[] = {TCP_POD_TEXTURE};
    };
    class STB_62nd_SupplyPod_Explosives: STB_62nd_SupplyPod_Empty
    {
        hiddenSelectionsTextures[] = {TCP_POD_TEXTURE};
    };
    class STB_62nd_SupplyPod_Launchers: STB_62nd_SupplyPod_Empty
    {
        hiddenSelectionsTextures[] = {TCP_POD_TEXTURE};
    };
    class STB_62nd_SupplyPod_Equipment: STB_62nd_SupplyPod_Empty
    {
        hiddenSelectionsTextures[] = {TCP_POD_TEXTURE};
    };
};

class CfgFunctions
{
    class STB
    {
        class tcp_supply_pods
        {
            file = "\z\62stb\addons\62stb_compat_tcp_supply_pods\functions";
            class offsetAttachedPods {};
        };
    };
    class OPTRE
    {
        class PelicanMagLiftSystem
        {
            class PelicanLoadSupplyPodsMenuLoad
            {
                file = "\z\62stb\addons\62stb_compat_tcp_supply_pods\functions\fn_menuLoad.sqf";
            };
        };
        class SupportSystem
        {
            class CS_PelicanDropSupplys
            {
                file = "\z\62stb\addons\62stb_compat_tcp_supply_pods\functions\fn_supplyDrop.sqf";
            };
        };
    };
};
