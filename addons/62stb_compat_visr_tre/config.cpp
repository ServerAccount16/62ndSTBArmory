class CfgPatches {
    class STB_compat_visr_tre {
        name = "62nd STB - VISR and TRE Jammer";
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {"STB_compat_tcp_visr","tre_api","tre_sys_jamming","cba_common"};
        skipWhenMissingDependencies = 1;
        units[] = {};
        weapons[] = {};
    };
};
class CfgFunctions {
    class STB_VisrTRE {
        class Integration {
            file = "\z\62stb\addons\62stb_compat_visr_tre";
            class jammer {};
        };
    };
};
// Extend the existing Eden module. Keep the base class and original attribute
// properties so saved missions keep their selections and default to radio off.
class CfgVehicles {
    class Logic;
    class Module_F: Logic {
        class AttributesBase {
            class Checkbox;
            class Edit;
        };
    };
    class STB_VisrJammer: Module_F {
        function = "STB_VisrTRE_fnc_jammer";
        functionPriority = 10;
        class Attributes: AttributesBase {
            class Radio: Checkbox {
                property = "STB_VisrJammer_Radio";
                displayName = "Jam TRE radio comms";
                tooltip = "Affects all sides on the selected frequencies. TRE controls propagation and range independently of VISR radius.";
                typeName = "BOOL";
                defaultValue = "false";
                expression = "_this setVariable ['STB_Visr_radioJam',_value]";
            };
            class Power: Edit {
                property = "STB_VisrJammer_Power";
                displayName = "TRE power (W)";
                tooltip = "1 to 100000 W. Wider bands spread the available power across more channels.";
                typeName = "NUMBER";
                defaultValue = "35";
                expression = "_this setVariable ['STB_Visr_radioPower',_value]";
            };
            class BandMin: Edit {
                property = "STB_VisrJammer_BandMin";
                displayName = "TRE lower frequency (MHz)";
                tooltip = "1 to 10000 MHz. The 400 to 401 MHz defaults cover all four stock 888S presets.";
                typeName = "NUMBER";
                defaultValue = "400";
                expression = "_this setVariable ['STB_Visr_radioLow',_value]";
            };
            class BandMax: Edit {
                property = "STB_VisrJammer_BandMax";
                displayName = "TRE upper frequency (MHz)";
                tooltip = "1 to 10000 MHz. Set both ends to the same frequency for a single channel.";
                typeName = "NUMBER";
                defaultValue = "401";
                expression = "_this setVariable ['STB_Visr_radioHigh',_value]";
            };
        };
    };
};
