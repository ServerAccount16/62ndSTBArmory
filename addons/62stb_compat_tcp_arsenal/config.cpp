class CfgPatches
{
   class STB_compat_tcp_arsenal
   {
      units[] = {};
      weapons[] = {};
      requiredVersion = 2.18;
      requiredAddons[] =
      {
         "STB_main",
         "STB_compat_ace_arsenal",
         "TCP_Ui",
         "TCP_Compat_ACE"
      };
      author = "62nd STB";
   };
};

class Extended_DisplayLoad_EventHandlers
{
   class RscDisplayMain
   {
      class STB_compat_tcp_arsenal
      {
         onLoad = "(_this # 0) call STB_fnc_hookTcpArsenalButton;";
      };
   };
};
