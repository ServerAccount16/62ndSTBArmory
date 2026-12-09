class CfgPatches
{
   class STB_compat_tcp_ace_huntir
   {
      units[] = {};
      weapons[] = {};
      requiredVersion = 2.18;
      requiredAddons[] =
      {
         "TCP_Weapons_Launchers_M319",
         "TCP_Weapons_Ammo_40_HE",
         "ace_huntir"
      };
      author = "62nd STB";
   };
};

class CfgMagazineWells
{
   class TCP_40_1
   {
      STB_compat_tcp_weapons[] =
      {
         "ACE_HuntIR_M203"
      };
   };
};
