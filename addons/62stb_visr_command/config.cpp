class CfgPatches {
    class STB_visr_command {
        name = "62nd STB - VISR Command";
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {"STB_compat_tcp_visr","ace_common","ace_interact_menu","cba_events","cba_settings","cba_common","tre_api","tre_sys_core","tre_sys_bf888s","tre_sys_data","tre_sys_radio","tre_sys_signal","tre_sys_jamming","tre_sys_modes"};
        skipWhenMissingDependencies = 1;
        units[] = {};
        weapons[] = {};
    };
};
class CfgRemoteExec {
    class Functions {
        class STB_Link_fnc_route {allowedTargets = 2; jip = 0;};
        // Hosted players also receive on the server. The handler checks the source.
        class STB_Link_fnc_receive {allowedTargets = 0; jip = 0;};
    };
};
class Extended_PreInit_EventHandlers {
    class STB_Link {
        init = "call compile preprocessFileLineNumbers '\z\62stb\addons\62stb_visr_command\settings.sqf'";
    };
};
class CfgFunctions {
    class STB_Link {
        class Diagnostics {
            file = "\z\62stb\addons\62stb_visr_command";
            class init {postInit = 1;};
            class radio {};
            class scan {};
            class probe {};
            class draw {};
            class orders {};
            class faults {};
            class blocked {};
            class commandMenu {};
            class authority {};
            class scope {};
            class catalog {};
            class direct {};
            class send {};
            class route {};
            class receive {};
            class audience {};
            class targets {};
            class sequenceMenu {};
            class sequence {};
            class countdown {};
            class commandHUD {};
            class roe {};
            class designate {};
            class target {};
            class mouse {};
            class preview {};
            class facing {};
            class navigation {};
            class place {};
            class responses {};
            class orderView {};
            class orderOverlay {};
            class logMenu {};
            class logHUD {};
            class incoming {};
            class markers {};
            class marker {};
            class clear {};
        };
    };
};
// A real modal dialog owns both clicks until release. No gameplay display
// mouse hooks, simulated fire events or global input toggles.
class STB_Link_Designation {
    idd = -1;
    movingEnable = 0;
    enableSimulation = 1;
    onLoad = "uiNamespace setVariable ['STB_Link_dialog',_this select 0]";
    onUnload = "uiNamespace setVariable ['STB_Link_dialog',displayNull]";
    class controls {};
};
