class CfgVehicles {
    class Logic;
    class Module_F: Logic {
        class AttributesBase {
            class Edit;
            class Checkbox;
        };
    };
    class STB_VisrJammer: Module_F {
        scope = 2;
        displayName = "VISR Jammer";
        category = "Effects";
        function = "STB_Visr_fnc_jammer";
        isGlobal = 0;
        isTriggerActivated = 1;
        isDisposable = 0;
        class Attributes: AttributesBase {
            class Radius: Edit {
                property = "STB_VisrJammer_Radius";
                displayName = "VISR radius (m)";
                tooltip = "3D distance for the motion tracker and tactical link. Zero disables both VISR effects.";
                typeName = "NUMBER";
                defaultValue = "100";
                expression = "_this setVariable ['STB_Visr_radius',_value]";
            };
            class Tracker: Checkbox {
                property = "STB_VisrJammer_Tracker";
                displayName = "Jam motion tracker";
                typeName = "BOOL";
                defaultValue = "true";
                expression = "_this setVariable ['STB_Visr_tracker',_value]";
            };
            class Link: Checkbox {
                property = "STB_VisrJammer_Link";
                displayName = "Jam telemetry and HUD orders";
                tooltip = "Interrupts squad telemetry, ready checks and HUD orders independently of voice.";
                typeName = "BOOL";
                defaultValue = "true";
                expression = "_this setVariable ['STB_Visr_link',_value]";
            };
        };
    };
};
