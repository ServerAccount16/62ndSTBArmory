class CfgPatches
{
   class STB_compat_tcp_vehicles
   {
      units[] = {};
      weapons[] = {};
      requiredVersion = 2.18;
      requiredAddons[] =
      {
         "STB_main",
         "TCP_Soft_M12A",
         "TCP_Compat_TFAR",
         // CfgPatches name used by TCP's nested TFAR M12A config.
         "SUBADDON5",
         "tfar_core"
      };
      skipWhenMissingDependencies = 1;
      author = "62nd STB";
   };
};

class CfgVehicles
{
   class Car_F;

   class TCP_M12A_base: Car_F
   {
      TFAR_hasIntercom = 0;
   };
};
