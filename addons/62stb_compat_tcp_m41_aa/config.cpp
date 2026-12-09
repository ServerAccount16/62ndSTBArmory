class CfgPatches
{
    class STB_compat_tcp_m41_aa
    {
        units[] = {"STB_Magazine_2Rnd_102mm_HEAA_Mag"};
        weapons[] = {};
        magazines[] = {"STB_2Rnd_102mm_Mag_HEAA"};
        ammo[] = {"STB_M_102mm_HEAA"};
        requiredVersion = 2.18;
        requiredAddons[] = {"TCP_Weapons_Ammo_102_HEAT", "TCP_Weapons_Launchers_M41"};
        author = "62nd STB";
    };
};

class SensorTemplateIR;

class CfgAmmo
{
    class TCP_M_102mm_HEAT;
    class STB_M_102mm_HEAA: TCP_M_102mm_HEAT
    {
        // Keep TCP's warhead, propulsion, steering and countermeasure balance.
        // Native IR fire-and-forget guidance; airLock = 2 restricts locks to air targets.
        aiAmmoUsageFlags = 256;
        allowAgainstInfantry = 0;
        irLock = 1;
        airLock = 2;
        laserLock = 0;
        nvLock = 0;
        manualControl = 0;
        weaponLockSystem = 2 + 16;
        flightProfiles[] = {"Direct"};

        class Components
        {
            class SensorsManagerComponent
            {
                class Components
                {
                    class IRSensorComponent: SensorTemplateIR
                    {
                        angleRangeHorizontal = 7;
                        angleRangeVertical = 4.5;
                        groundNoiseDistanceCoef = 0.2;
                        maxGroundNoiseDistance = 50;
                        maxTrackableSpeed = 250;
                        class AirTarget
                        {
                            minRange = 500;
                            maxRange = 3500;
                            objectDistanceLimitCoef = -1;
                            viewDistanceLimitCoef = 1;
                        };
                        class GroundTarget
                        {
                            minRange = 0;
                            maxRange = 0;
                            objectDistanceLimitCoef = 1;
                            viewDistanceLimitCoef = 1;
                        };
                    };
                };
            };
        };
    };
};

class CfgWeapons
{
    class Launcher_Base_F;
    class TCP_launch_M41: Launcher_Base_F
    {
        // Add IR support to TCP's laser/position lock mask. Brown variant inherits it.
        weaponLockSystem = 2 + 4 + 8 + 16;
    };
};

class CfgMagazines
{
    class TCP_2Rnd_102mm_Mag_HEAT;
    class STB_2Rnd_102mm_Mag_HEAA: TCP_2Rnd_102mm_Mag_HEAT
    {
        ammo = "STB_M_102mm_HEAA";
        displayName = "Dual 102 mm M19 HEAA Missile Tubes";
        displayNameShort = "HEAA";
        descriptionShort = "102 mm anti-air missiles<br/>Rounds: 2<br/>Infrared lock-on; direct attack";
    };
};

class CfgMagazineWells
{
    class TCP_102_2
    {
        STB_compat_tcp_m41_aa[] = {"STB_2Rnd_102mm_Mag_HEAA"};
    };
};

class CfgVehicles
{
    class TCP_Magazine_2Rnd_102mm_HEAT_Mag;
    class STB_Magazine_2Rnd_102mm_HEAA_Mag: TCP_Magazine_2Rnd_102mm_HEAT_Mag
    {
        displayName = "Dual 102 mm M19 HEAA Missile Tubes";
        class TransportMagazines
        {
            class _xx_STB_2Rnd_102mm_Mag_HEAA
            {
                magazine = "STB_2Rnd_102mm_Mag_HEAA";
                count = 1;
            };
        };
    };
};
