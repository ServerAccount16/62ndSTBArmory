class CfgPatches {
    class STB_compat_tcp_visr {
        name = "62nd STB - VISR";
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {"A3_Ui_F","A3_Modules_F","cba_main","cba_settings","cba_keybinding","cba_events","cba_xeh","TCP_Ui","TCP_Functions"};
        skipWhenMissingDependencies = 1;
        units[] = {"STB_VisrJammer"};
        weapons[] = {};
    };
};
class Extended_PreInit_EventHandlers {
    class STB_Visr {
        init = "call compile preprocessFileLineNumbers '\z\62stb\addons\62stb_compat_tcp_visr\settings.sqf'";
    };
};
class CfgFunctions {
    class STB_Visr {
        class Telemetry {
            file = "\z\62stb\addons\62stb_compat_tcp_visr";
            class init {postInit = 1;};
            class damageInit {};
            class damageReady {};
            class damageHit {};
            class damageFrame {};
            class damageSquad {};
            class damageStop {};
            class systems {};
            class systemsHUD {};
            class systemsFrame {};
            class trackerNoise {};
            class repairTracker {};
            class systemsAction {};
            class systemsHit {};
            class jammer {};
            class boot {};
            class stopBoot {};
            class trackHelmet {};
            class rimLayout {};
            class rimFrame {};
            class shutdown {};
            class powerTone {};
            class sync {};
            class network {};
            class checks {};
            class bind {};
            class action {};
            class status {};
            class roster {};
            class sample {};
            class tag {};
            class live {};
            class flatline {};
            class update {};
            class radio {};
            class showRoster {};
            class layout {};
        };
    };
};
#include "jammer.hpp"
class RscText;
class STB_VisrLabel: RscText {
    style = 2;
    font = "RobotoCondensed";
    shadow = 1;
    colorBackground[] = {0,0,0,0};
};
class STB_VisrRosterText: STB_VisrLabel {
    style = 0;
};
class RscTitles {
    class STB_VisrFlatline {
        idd = -1;
        duration = 2.5;
        fadeIn = 0;
        fadeOut = 0.35;
        onLoad = "uiNamespace setVariable ['STB_Visr_flatlineDisplay',_this select 0]";
        class controls {};
    };
    class STB_VisrBoot {
        idd = -1;
        duration = 3;
        fadeIn = 0;
        fadeOut = 0;
        onLoad = "uiNamespace setVariable ['STB_Visr_bootDisplay',_this select 0]";
        onUnload = "uiNamespace setVariable ['STB_Visr_bootDisplay',displayNull]";
        class controls {};
    };
    class STB_VisrSystems: STB_VisrBoot {
        duration = 1e10;
        onLoad = "uiNamespace setVariable ['STB_Visr_systemDisplay',_this select 0]";
        onUnload = "uiNamespace setVariable ['STB_Visr_systemDisplay',displayNull]";
    };
    class STB_VisrShutdown: STB_VisrBoot {
        duration = 0.5;
        onLoad = "uiNamespace setVariable ['STB_Visr_shutdownDisplay',_this select 0]";
        onUnload = "uiNamespace setVariable ['STB_Visr_shutdownDisplay',displayNull]";
    };
    class STB_VisrPreview {
        idd = -1;
        duration = 1e10;
        fadeIn = 0.15;
        fadeOut = 0;
        onLoad = "uiNamespace setVariable ['STB_Visr_display',_this select 0]";
        onUnload = "uiNamespace setVariable ['STB_Visr_display',displayNull]";
        class controls {};
    };
};
