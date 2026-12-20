// TCPxContingency Patch, copyright (c) 2026 Weber. See the Armory LICENSE.
// Keep the standalone patch ID for existing missions.
class CfgPatches
{
    class TCPxContingency_Patch
    {
        author = "Weber";
        units[] = {};
        weapons[] = {"TCP_optic_M5BSLSV", "TCP_optic_M5BSLSV_Blue"};
        ammo[] = {};
        magazines[] = {};
        requiredVersion = 2.18;
        skipWhenMissingDependencies = 1;
        requiredAddons[] =
        {
            "A3_Weapons_F",
            "cba_main",
            "CTGCY_Weapons",
            "CTGCY_Scopes",
            "TCP_Weapons",
            "TCP_Weapons_Ins",
            "TCP_Weapons_Acc_Optic",
            "TCP_Weapons_Acc_Optic_EVOSD",
            "TCP_Weapons_Acc_Optic_EVOSJ",
            "TCP_Weapons_Acc_Optic_EVOSM",
            "TCP_Weapons_Acc_Optic_M11VERO",
            "TCP_Weapons_Acc_Optic_M5BSLSV",
            "TCP_Weapons_Acc_Optic_M81ERO",
            "TCP_Weapons_Acc_Optic_Oracle_N",
            "TCP_Weapons_Ins_Acc_Optic_EVOSJ1",
            "TCP_Weapons_Ins_Acc_Optic_M27RCO",
            "TCP_Weapons_Ins_Acc_Optic_M43RCO",
            "TCP_Weapons_Launchers_M41"
        };
    };
};

class CfgWeapons
{
    class InventoryOpticsItem_Base_F;
    class ItemCore;
    class TCP_OpticsMode_Base_2D;
    class TCP_OpticsMode_Base_Irons;

    //--------------------------------------------------------------------
    //  Optics
    //--------------------------------------------------------------------
    class TCP_OpticsMode_Base_3D
    {
        opticsID = 1;
        useModelOptics = 0;
        opticsZoomMin = 0.25;
        opticsZoomMax = 1.25;
        opticsZoomInit = 0.75;
        memoryPointCamera = "eye";
        opticsFlare = 0;
        opticsDisablePeripherialVision = 0;
        discreteDistance[] = {100, 200, 300};
        discreteDistanceInitIndex = 0;
        distanceZoomMin = 50;
        distanceZoomMax = 500;
        cameraDir = "";
        visionMode[] = {"Normal", "NVG", "TI"};
        opticsPPEffects[] = {"Default"};
        thermalMode[] = {0};
    };
    class TCP_optic_EVOSJ: ItemCore
    {
        weaponInfoType = "CTGCY_Smartlink_AR";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class EVOSJ: TCP_OpticsMode_Base_3D
                {
                };
                class SmartLink: EVOSJ
                {
                    opticsID = 2;
                    useModelOptics = 1;
                    memoryPointCamera = "opticView";
                    opticsZoomMin = 0.18;
                    opticsZoomMax = 0.09;
                    opticsZoomInit = 0.18;
                    discreteInitIndex = 0;
                    discretefov[] = {0.18, 0.09};
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_AR_SmartLink_1-4.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_AR_SmartLink_2-8.p3d"};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                };
            };
        };
    };
    class TCP_optic_EVOSJ1: ItemCore
    {
        weaponInfoType = "CTGCY_Smartlink_AR";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class EVOSJ: TCP_OpticsMode_Base_3D
                {
                };
                class SmartLink: EVOSJ
                {
                    opticsID = 2;
                    useModelOptics = 1;
                    memoryPointCamera = "opticView";
                    opticsZoomMin = 0.18;
                    opticsZoomMax = 0.09;
                    opticsZoomInit = 0.18;
                    discreteInitIndex = 0;
                    discretefov[] = {0.18, 0.09};
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_AR_SmartLink_1-4.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_AR_SmartLink_2-8.p3d"};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                };
            };
        };
    };
    class TCP_optic_EVOSM: ItemCore
    {
        weaponInfoType = "CTGCY_Smartlink_LMG";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class ERO: TCP_OpticsMode_Base_3D {};
                class SmartLink: ERO
                {
                    opticsID = 2;
                    useModelOptics = 1;
                    memoryPointCamera = "opticView2";
                    opticsZoomMin = 0.18000001;
                    opticsZoomMax = 0.090000004;
                    opticsZoomInit = 0.18000001;
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    distanceZoomMin = 50;
                    distanceZoomMax = 500;
                    discreteInitIndex = 0;
                    opticsPPEffects[] = { "Default" };
                    discretefov[] = {0.18000001, 0.090000004};
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_LMG_SmartLink_1-4.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_LMG_SmartLink_2-8.p3d"};
                };
            };
        };
    };
    class TCP_optic_EVOSD: ItemCore
    {
        weaponInfoType = "CTGCY_DMR_Display_Info";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class EVOSD
                {
                    opticsID = 1;
                    useModelOptics = 1;
                    opticsZoomMin = 0.125;
                    opticsZoomMax = 0.03125;
                    opticsZoomInit = 0.125;
                    discreteInitIndex = 0;
                    discretefov[] = {0.125, 0.063000001, 0.03125};
                    discreteDistance[] = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 50;
                    distanceZoomMax = 2000;
                    opticsPPEffects[] = {""};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_DMR_Scope_2.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_DMR_Scope_4.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_DMR_Scope_8.p3d"};
                    visionMode[] = {"Normal", "NVG", "TI"};
                    thermalMode[] = {0};
                    cameraDir = "";
                };
            };
        };
    };
    class TCP_optic_M11VERO: ItemCore
    {
        weaponInfoType = "CTGCY_DMR_Display_Info";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class ERO: TCP_OpticsMode_Base_3D {};
                class SmartLink: ERO
                {
                    opticsID = 1;
                    useModelOptics = 1;
                    opticsZoomMin = 0.25;
                    opticsZoomMax = 0.082000002;
                    opticsZoomInit = 0.25;
                    discretefov[] = {0.25, 0.082000002};
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_VK78_Scope_1.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_VK78_Scope_3.p3d"};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    discreteDistance[] = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 50;
                    distanceZoomMax = 2000;
                    cameraDir = "";
                    visionMode[] = {"Normal", "NVG", "TI"};
                    thermalMode[] = {0};
                    opticsPPEffects[] = {""};
                };
            };
        };
    };
    class TCP_optic_M11VERO_Blue: TCP_optic_M11VERO
    {
        weaponInfoType = "CTGCY_DMR_Display_Info";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            mass = 8;
            modelOptics = "\A3\Weapons_F\empty.p3d";
            optics = 1;
            opticType = 1;
            class OpticsModes
            {
                class ERO: TCP_OpticsMode_Base_3D
                {
                };
                class SmartLink: ERO
                {
                    opticsID = 1;
                    useModelOptics = 1;
                    opticsZoomMin = 0.25;
                    opticsZoomMax = 0.082000002;
                    opticsZoomInit = 0.25;
                    discretefov[] = {0.25, 0.082000002};
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_VK78_Scope_1.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_VK78_Scope_3.p3d"};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    discreteDistance[] = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 50;
                    distanceZoomMax = 2000;
                    cameraDir = "";
                    visionMode[] = {"Normal", "NVG", "TI"};
                    thermalMode[] = {0};
                    opticsPPEffects[] = {""};
                };
            };
        };
    };
    class TCP_optic_M27RCO: ItemCore
    {
        weaponInfoType = "CTGCY_BR_Display_Info";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class Irons: TCP_OpticsMode_Base_Irons {};
                class EVOSD: TCP_OpticsMode_Base_2D
                {
                    opticsID = 1;
                    useModelOptics = 1;
                    opticsZoomMin = 0.125;
                    opticsZoomMax = 0.063;
                    opticsZoomInit = 0.125;
                    discretefov[] = {0.25, 0.082000002};
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_BR_Scope_2.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_BR_Scope_4.p3d"};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    discreteDistance[] = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 50;
                    distanceZoomMax = 2000;
                    cameraDir = "";
                    visionMode[] = {"Normal", "NVG", "TI"};
                    thermalMode[] = {0};
                    opticsPPEffects[] = {""};
                };
            };
        };
    };
    class TCP_optic_M5BSLSV: ItemCore
    {
        scope = 2;
        opticsFlare = 0;
        opticsDisablePeripherialVision = 0;
        weaponInfoType = "CTGCY_Smartlink_SMG";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            mass = 2;
            opticType = 1;
            optics = 1;
            class OpticsModes
            {
                class M5BSLSV: TCP_OpticsMode_Base_3D
                {
                    opticsID = 1;
                    useModelOptics = 0;
                    opticsPPEffects[] = {""};
                    opticsZoomMin = 0.375;
                    opticsZoomMax = 1.25;
                    opticsZoomInit = 0.75;
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    memoryPointCamera = "eye";
                    visionMode[] = {"Normal", "NVG"};
                    discreteDistance[] = {200};
                    discreteDistanceInitIndex = 0;
                    distanceZoomMin = 200;
                    distanceZoomMax = 200;
                    distanceZoominit = 00;
                    cameraDir = "";
                };
                class SmartLink: M5BSLSV
                {
                    opticsID = 2;
                    useModelOptics = 1;
                    opticsPPEffects[] = {""};
                    opticsZoomMin = 0.125;
                    opticsZoomMax = 0.125;
                    opticsZoomInit = 0.125;
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    discretefov[] = {0.125};
                    distanceZoomMin = 50;
                    distanceZoomMax = 300;
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_SMG_Scope_2.p3d"};
                };
            };
        };
    };
    class TCP_optic_M5BSLSV_Blue: TCP_optic_M5BSLSV
    {
        scope = 2;
        opticsFlare = 0;
        opticsDisablePeripherialVision = 0;
        weaponInfoType = "CTGCY_Smartlink_SMG";
        class ItemInfo: ItemInfo
        {
            mass = 2;
            opticType = 1;
            optics = 1;
            class OpticsModes: OpticsModes
            {
                class M5BSLSV: TCP_OpticsMode_Base_3D
                {
                    opticsID = 1;
                    useModelOptics = 0;
                    opticsPPEffects[] = {""};
                    opticsZoomMin = 0.375;
                    opticsZoomMax = 1.25;
                    opticsZoomInit = 0.75;
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    memoryPointCamera = "eye";
                    visionMode[] = {"Normal", "NVG"};
                    discreteDistance[] = {200};
                    discreteDistanceInitIndex = 0;
                    distanceZoomMin = 200;
                    distanceZoomMax = 200;
                    distanceZoominit = 00;
                    cameraDir = "";
                };
                class SmartLink: M5BSLSV
                {
                    opticsID = 2;
                    useModelOptics = 1;
                    opticsPPEffects[] = {""};
                    opticsZoomMin = 0.125;
                    opticsZoomMax = 0.125;
                    opticsZoomInit = 0.125;
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    discretefov[] = {0.125};
                    distanceZoomMin = 50;
                    distanceZoomMax = 300;
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_SMG_Scope_2.p3d"};
                };
            };
        };
    };
    class TCP_optic_Oracle_N: ItemCore
    {
        weaponInfoType = "CTGCY_SRS_Display_Info";
        ace_scopeZeroRange = 100;
        opticsFlare = 0;
        opticsDisablePeripherialVision = 0;
        discreteInitIndex = 0;
        ace_scopeHeightAboveRail = 3.4579;
        ace_scopeAdjust_vertical[] = {-5, 35};
        ace_scopeAdjust_horizontal[] = {-10, 10};
        ace_scopeAdjust_verticalIncrement = 0.1;
        ace_scopeAdjust_horizontalIncrement = 0.1;
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class 2D
                {
                    opticsID = 2;
                    useModelOptics = 1;
                    opticsPPEffects[] = {"OpticsCHAbera1", "OpticsBlur1"};
                    opticsZoomMin = 0.0099999998;
                    opticsZoomMax = 0.25;
                    opticsZoomInit = 0.25;
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discretefov[] = {0.25, 0.050000001, 0.025, 0.0099999998};
                    discreteInitIndex = 0;
                    discreteDistance[] = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 100;
                    distanceZoomMax = 2000;
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_SRS_Scope_5.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_SRS_Scope_10.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_SRS_Scope_25.p3d"};
                    visionMode[] = {"Normal", "NVG", "TI"};
                    thermalMode[] = {0};
                };
                class R2T
                {
                    opticsID = 1;
                    useModelOptics = 0;
                    opticsPPEffects[] = {"OpticsCHAbera5", "OpticsBlur5"};
                    discreteDistance[] = {100, 300, 400, 500, 600, 700, 800, 900, 1000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 100;
                    distanceZoomMax = 1000;
                    opticsZoomMin = 0.75;
                    opticsZoomMax = 0.75;
                    opticsZoomInit = 0.75;
                    opticsFlare = 1;
                    opticsDisablePeripherialVision = 0;
                    memoryPointCamera = "opticView";
                };
            };
        };
        ACE_barrelTwist = 152.39999;
        ACE_barrelLength = 1016;
        ACE_overheating_mrbs = 4000;
        ACE_overheating_slowdownFactor = 1.25;
        ACE_overheating_allowSwapBarrel = 0;
        ACE_overheating_dispersion = 4.9999999e-006;
        ACE_arsenal_hide = 0;
        ACE_twistDirection = 1;
        ace_overheating_closedBolt = 1;
        ACE_overheating_barrelMass = 62.610001;
    };

    class TCP_optic_M43RCO: ItemCore
    {
        scope = 2;
        weaponInfoType = "CTGCY_BR_Display_Info";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            mass = 10;
            modelOptics = "\A3\Weapons_F\empty.p3d";
            optics = 1;
            opticType = 2;
            class OpticsModes
            {
                class Irons: TCP_OpticsMode_Base_Irons {};
                class EVOSD
                {
                    opticsID = 1;
                    useModelOptics = 1;
                    opticsZoomMin = 0.125;
                    opticsZoomMax = 0.063;
                    opticsZoomInit = 0.125;
                    discretefov[] = {0.25, 0.082000002};
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_BR_Scope_2.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_BR_Scope_4.p3d"};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    discreteDistance[] = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 50;
                    distanceZoomMax = 2000;
                    cameraDir = "";
                    visionMode[] = {"Normal", "NVG", "TI"};
                    thermalMode[] = {0};
                    opticsPPEffects[] = {""};
                };
            };
        };
    };
    class TCP_optic_M43RCO_CRS: TCP_optic_M43RCO
    {
        weaponInfoType = "CTGCY_BR_Display_Info";
    };
    class TCP_optic_M43RCO_CRS_CUP: TCP_optic_M43RCO
    {
        weaponInfoType = "CTGCY_BR_Display_Info";
    };
    class TCP_optic_M43RCO_CUP: TCP_optic_M43RCO
    {
        weaponInfoType = "CTGCY_BR_Display_Info";
    };
    class TCP_optic_M81ERO: ItemCore
    {
        weaponInfoType = "CTGCY_DMR_Display_Info";
        class ItemInfo: InventoryOpticsItem_Base_F
        {
            class OpticsModes
            {
                class ERO: TCP_OpticsMode_Base_3D
                {
                };
                class SmartLink: ERO
                {
                    opticsID = 1;
                    useModelOptics = 1;
                    opticsZoomMin = 0.25;
                    opticsZoomMax = 0.082000002;
                    opticsZoomInit = 0.25;
                    discretefov[] = {0.25, 0.082000002};
                    memoryPointCamera = "opticView";
                    modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_VK78_Scope_1.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_VK78_Scope_3.p3d"};
                    opticsFlare = 0;
                    opticsDisablePeripherialVision = 0;
                    discreteInitIndex = 0;
                    discreteDistance[] = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150, 1200, 1250, 1300, 1350, 1400, 1450, 1500, 1550, 1600, 1650, 1700, 1750, 1800, 1850, 1900, 1950, 2000};
                    discreteDistanceInitIndex = 1;
                    distanceZoomMin = 50;
                    distanceZoomMax = 2000;
                    cameraDir = "";
                    visionMode[] = {"Normal", "NVG", "TI"};
                    thermalMode[] = {0};
                    opticsPPEffects[] = {""};
                };
            };
        };
    };

    // M41 SPNKR Rocket Launcher Optic
    class Launcher_Base_F;
    class TCP_launch_M41: Launcher_Base_F
    {
        modelOptics[] = {"\CTGCY_Weapons\data\scopes\UI\CTGCY_SPNKR_Scope_2.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_SPNKR_Scope_4.p3d", "\CTGCY_Weapons\data\scopes\UI\CTGCY_SPNKR_Scope_6.p3d"};
        weaponInfoType = "CTGCY_SPNKR_Display_Info";
        class OpticsModes
        {
            class 2D
            {
                opticsID = 1;
                useModelOptics = 1;
                opticsPPEffects[] = {"OpticsCHAbera1", "OpticsBlur1"};
                opticsFlare = 0;
                opticsZoomMin = 0.125;
                opticsZoomMax = 0.041999999;
                opticsZoomInit = 0.125;
                distanceZoomMin = 300;
                distanceZoomMax = 300;
                memoryPointCamera = "eye";
                cameraDir = "look";
                visionMode[] = {"Normal", "NVG", "Ti"};
                thermalMode[] = {0, 1};
                opticsDisablePeripherialVision = 1;
                discretefov[] = {0.125, 0.052499998, 0.041999999};
                discreteInitIndex = 0;
            };
        };
    };
};
