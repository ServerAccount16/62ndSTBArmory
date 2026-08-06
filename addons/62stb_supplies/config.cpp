/*
  62nd STB supply pods.

  This follows the same layout as the 12th MEU supply pod config: one empty
  OPTRE-derived base pod, simple inherited variants, and a Pelican Supply Drop
  module dropdown that includes the custom pods.
*/

#pragma hemtt suppress pw3_padded_arg config

class CfgPatches
{
  class STB_supplies
  {
    units[] =
    {
      "STB_62nd_SupplyPod_Empty",
      "STB_62nd_SupplyPod_Munitions",
      "STB_62nd_SupplyPod_HeavyMunitions",
      "STB_62nd_SupplyPod_Medical",
      "STB_62nd_SupplyPod_Explosives",
      "STB_62nd_SupplyPod_Launchers",
      "STB_62nd_SupplyPod_Equipment"
    };
    weapons[] = {};
    requiredVersion = 0.1;
    requiredAddons[] =
    {
      "STB_main",
      "OPTRE_Misc_Crates",
      "OPTRE_Modules"
    };
  };
};

class CfgVehicles
{
  class OPTRE_Ammo_SupplyPod_Empty;

  class STB_62nd_SupplyPod_Empty: OPTRE_Ammo_SupplyPod_Empty
  {
    author = "62nd STB";
    scope = 2;
    scopeCurator = 2;
    scopeArsenal = 2;
    displayName = "[62nd] Supply Pod (Empty)";
    faction = "62nd_BLUE_62nd_F";
    editorCategory = "STB_62nd_SFB";
    editorSubcategory = "STB_62nd_SupplyPods";
    vehicleClass = "OPTRE_UNSC_Ammo_class";
    transportMaxWeapons = 25;
    transportMaxMagazines = 100;
    class TransportMagazines {};
    class TransportWeapons {};
    class TransportItems {};
  };

  class STB_62nd_SupplyPod_Munitions: STB_62nd_SupplyPod_Empty
  {
    displayName = "[62nd] Supply Pod (Munitions)";
    hiddenselectionstextures[] = {"optre_misc\crates\data\OPTRE_MA37_Pod.paa"};
    class TransportMagazines
    {
      class _xx_TCP_1Rnd_12Gauge_Shell_Pellets { magazine = "TCP_1Rnd_12Gauge_Shell_Pellets"; count = 20; };
      class _xx_TCP_1Rnd_12Gauge_Shell_Slug { magazine = "TCP_1Rnd_12Gauge_Shell_Slug"; count = 20; };
      class _xx_TCP_12Rnd_127x30_46_Mag { magazine = "TCP_12Rnd_127x30_46_Mag"; count = 15; };
      class _xx_TCP_24Rnd_127x20_Mag { magazine = "TCP_24Rnd_127x20_Mag"; count = 15; };
      class _xx_TCP_60Rnd_5x23_Mag { magazine = "TCP_60Rnd_5x23_Mag"; count = 10; };
      class _xx_TCP_20Rnd_65x48_Mag { magazine = "TCP_20Rnd_65x48_Mag"; count = 10; };
      class _xx_TCP_32Rnd_762x51_Mag { magazine = "TCP_32Rnd_762x51_Mag"; count = 40; };
      class _xx_TCP_15Rnd_762x51_Mag_BTHP { magazine = "TCP_15Rnd_762x51_Mag_BTHP"; count = 10; };
      class _xx_TCP_36Rnd_95x40_Mag { magazine = "TCP_36Rnd_95x40_Mag"; count = 20; };
    };
    class TransportWeapons {};
    class TransportItems {};
  };

  class STB_62nd_SupplyPod_HeavyMunitions: STB_62nd_SupplyPod_Empty
  {
    displayName = "[62nd] Supply Pod (Heavy Munitions)";
    hiddenselectionstextures[] = {"optre_misc\crates\data\OPTRE_SRSD_Pod.paa"};
    class TransportMagazines
    {
      class _xx_TCP_200Rnd_762x51_Mag_Tracer_Yellow { magazine = "TCP_200Rnd_762x51_Mag_Tracer_Yellow"; count = 6; };
      class _xx_OPTRE_csw_200Rnd_127x99 { magazine = "OPTRE_csw_200Rnd_127x99"; count = 6; };
      class _xx_OPTRE_50Rnd_127x99_M250_Box { magazine = "OPTRE_50Rnd_127x99_M250_Box"; count = 6; };
      class _xx_TCP_4Rnd_127x99_Mag { magazine = "TCP_4Rnd_127x99_Mag"; count = 6; };
    };
    class TransportWeapons {};
    class TransportItems {};
  };

  class STB_62nd_SupplyPod_Medical: STB_62nd_SupplyPod_Empty
  {
    displayName = "[62nd] Supply Pod (Medical)";
    hiddenselectionstextures[] = {"optre_misc\crates\data\OPTRE_Medical_Pod.paa"};
    class TransportMagazines {};
    class TransportWeapons {};
    class TransportItems
    {
      class _xx_kat_IFAK { name = "kat_IFAK"; count = 35; };
      class _xx_kat_AFAK { name = "kat_AFAK"; count = 10; };
      class _xx_kat_MFAK { name = "kat_MFAK"; count = 10; };
      class _xx_UNSCI_Biofoam { name = "UNSCI_Biofoam"; count = 20; };
      class _xx_UNSCI_Medkit { name = "UNSCI_Medkit"; count = 5; };
      class _xx_UNSCI_MediGel_Canister { name = "UNSCI_MediGel_Canister"; count = 20; };
      class _xx_UNSCI_MediGel_40ml { name = "UNSCI_MediGel_40ml"; count = 60; };
      class _xx_kat_bloodIV_O_N { name = "kat_bloodIV_O_N"; count = 25; };
      class _xx_kat_bloodIV_O_N_500 { name = "kat_bloodIV_O_N_500"; count = 25; };
    };
  };

  class STB_62nd_SupplyPod_Explosives: STB_62nd_SupplyPod_Empty
  {
    displayName = "[62nd] Supply Pod (Explosives)";
    class TransportMagazines
    {
      class _xx_OPTRE_CSW_1Rnd_122mm_Mo_Shells { magazine = "OPTRE_CSW_1Rnd_122mm_Mo_Shells"; count = 15; };
    };
    class TransportWeapons {};
    class TransportItems
    {
      class _xx_tsp_breach_block_mag { name = "tsp_breach_block_mag"; count = 8; };
      class _xx_C7_Remote_Mag { name = "C7_Remote_Mag"; count = 8; };
      class _xx_C12_Remote_Mag { name = "C12_Remote_Mag"; count = 8; };
    };
  };

  class STB_62nd_SupplyPod_Launchers: STB_62nd_SupplyPod_Empty
  {
    displayName = "[62nd] Supply Pod (Launchers)";
    hiddenselectionstextures[] = {"optre_misc\crates\data\OPTRE_M41_Pod.paa"};
    class TransportMagazines
    {
      class _xx_TCP_2Rnd_102mm_Mag_HEAT { magazine = "TCP_2Rnd_102mm_Mag_HEAT"; count = 2; };
      class _xx_TCP_2Rnd_102mm_Mag_HEAP { magazine = "TCP_2Rnd_102mm_Mag_HEAP"; count = 2; };
    };
    class TransportWeapons
    {
      class _xx_TCP_launch_M41 { weapon = "TCP_launch_M41"; count = 1; };
      class _xx_DMNS_M96_LAW { weapon = "DMNS_M96_LAW"; count = 3; };
    };
    class TransportItems {};
  };

  class STB_62nd_SupplyPod_Equipment: STB_62nd_SupplyPod_Empty
  {
    displayName = "[62nd] Supply Pod (Equipment)";
    class TransportMagazines
    {
      class _xx_TCP_1Rnd_40_Shell_HE { magazine = "TCP_1Rnd_40_Shell_HE"; count = 25; };
      class _xx_TCP_1Rnd_40_Shell_Smoke_Red { magazine = "TCP_1Rnd_40_Shell_Smoke_Red"; count = 4; };
      class _xx_TCP_1Rnd_40_Shell_Smoke_White { magazine = "TCP_1Rnd_40_Shell_Smoke_White"; count = 8; };
      class _xx_Laserbatteries { magazine = "Laserbatteries"; count = 5; };
    };
    class TransportWeapons {};
    class TransportItems
    {
      class _xx_RS_Equip_Retention { name = "RS_Equip_Retention"; count = 10; };
      class _xx_ACE_CableTie { name = "ACE_CableTie"; count = 50; };
      class _xx_ACE_EntrenchingTool { name = "ACE_EntrenchingTool"; count = 5; };
      class _xx_ACE_IR_Strobe_Item { name = "ACE_IR_Strobe_Item"; count = 10; };
      class _xx_TCP_M21_SmokeBlue { name = "TCP_M21_SmokeBlue"; count = 10; };
      class _xx_TCP_M21_SmokeGreen { name = "TCP_M21_SmokeGreen"; count = 6; };
      class _xx_TCP_M21_SmokeOrange { name = "TCP_M21_SmokeOrange"; count = 6; };
      class _xx_TCP_M21_SmokePurple { name = "TCP_M21_SmokePurple"; count = 4; };
      class _xx_TCP_M21_SmokeRed { name = "TCP_M21_SmokeRed"; count = 6; };
      class _xx_TCP_M21_Smoke { name = "TCP_M21_Smoke"; count = 40; };
      class _xx_TCP_M21_SmokeYellow { name = "TCP_M21_SmokeYellow"; count = 6; };
      class _xx_ACE_M84 { name = "ACE_M84"; count = 30; };
      class _xx_TCP_M9R_Frag { name = "TCP_M9R_Frag"; count = 30; };
    };
  };

  class Logic;
  class Module_F: Logic
  {
    class Arguments {};
    class ModuleDescription {};
  };

  class Module_OPTRE_PelicanSupplyDrop: Module_F
  {
    side = 7;
    class Arguments
    {
      class box1
      {
        displayName = "Supply Pod 1";
        description = "Type of box required.";
        defaultValue = "rdm";
        typeName = "STRING";
        class values
        {
          class n1 { name = "none"; value = "none"; };
          class n2 { name = "Random Supply Pod"; value = "rdm"; default = 1; };
          class n3 { name = "Sniper [OLD] Supply Pod"; value = "OPTRE_Ammo_SupplyPod_Sniper"; };
          class n4 { name = "Medical Supply Pod"; value = "OPTRE_Ammo_SupplyPod_Medical"; };
          class n5 { name = "MA5B Supply Pod"; value = "OPTRE_Ammo_SupplyPod_AR"; };
          class n6 { name = "M73 LMG Supply Pod"; value = "OPTRE_Ammo_SupplyPod_LMG"; };
          class n7 { name = "M7 SMG Supply Pod"; value = "OPTRE_Ammo_SupplyPod_SMG"; };
          class n8 { name = "Pistol Supply Pod"; value = "OPTRE_Ammo_SupplyPod_Pistol"; };
          class n9 { name = "Shotgun Supply Pod"; value = "OPTRE_Ammo_SupplyPod_Shotgun"; };
          class n10 { name = "Launcher Supply Pod"; value = "OPTRE_Ammo_SupplyPod_Launcher"; };
          class n11 { name = "DMR Supply Pod"; value = "OPTRE_Ammo_SupplyPod_DMR"; };
          class n12 { name = "BR Supply Pod"; value = "OPTRE_Ammo_SupplyPod_BR"; };
          class n13 { name = "MA5K Supply Pod"; value = "OPTRE_Ammo_SupplyPod_MA5K"; };
          class n14 { name = "SRS99C Supply Pod"; value = "OPTRE_Ammo_SupplyPod_SRS99C"; };
          class n15 { name = "MA5C Supply Pod"; value = "OPTRE_Ammo_SupplyPod_ARC"; };
          class n16 { name = "MA5C-GL Supply Pod"; value = "OPTRE_Ammo_SupplyPod_ARC_GL"; };
          class n17 { name = "M37 Supply Pod"; value = "OPTRE_Ammo_SupplyPod_37"; };
          class n18 { name = "M37-GL Supply Pod"; value = "OPTRE_Ammo_SupplyPod_37_GL"; };
          class n19 { name = "MA5B-GL Supply Pod"; value = "OPTRE_Ammo_SupplyPod_AR_GL"; };
          class n20 { name = "CUSTOM Supply Pod"; value = "OPTRE_Ammo_SupplyPod_Empty"; };
          class n21 { name = "[62nd] Empty Supply Pod"; value = "STB_62nd_SupplyPod_Empty"; };
          class n22 { name = "[62nd] Munitions Supply Pod"; value = "STB_62nd_SupplyPod_Munitions"; };
          class n23 { name = "[62nd] Heavy Munitions Supply Pod"; value = "STB_62nd_SupplyPod_HeavyMunitions"; };
          class n24 { name = "[62nd] Medical Supply Pod"; value = "STB_62nd_SupplyPod_Medical"; };
          class n25 { name = "[62nd] Explosives Supply Pod"; value = "STB_62nd_SupplyPod_Explosives"; };
          class n26 { name = "[62nd] Launchers Supply Pod"; value = "STB_62nd_SupplyPod_Launchers"; };
          class n27 { name = "[62nd] Equipment Supply Pod"; value = "STB_62nd_SupplyPod_Equipment"; };
        };
      };
    };
  };
};
