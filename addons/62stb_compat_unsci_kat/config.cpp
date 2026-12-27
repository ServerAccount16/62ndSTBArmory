class CfgPatches {
    class STB_compat_unsci_kat {
        name = "62nd STB - UNSC Infirmary Biofoam-PTX synchronization";
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {"unsci_kam_compat", "kat_breathing", "cba_events", "cba_common", "cba_xeh"};
        skipWhenMissingDependencies = 1;
        units[] = {};
        weapons[] = {};
    };
};

class Extended_PostInit_EventHandlers {
    class STB_compat_unsci_kat {
        init = "call compile preprocessFileLineNumbers '\z\62stb\addons\62stb_compat_unsci_kat\XEH_postInit.sqf'";
    };
};
