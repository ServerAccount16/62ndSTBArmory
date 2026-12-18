class CfgPatches
{
    class STB_compat_tcp_hearing
    {
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.18;
        requiredAddons[] = {
            "ace_hearing",
            "TCP_Characters_BLUFOR_UNSC_Army_Headgear_helmet_CH43A",
            "TCP_Characters_BLUFOR_UNSC_Army_Headgear_helmet_ECH35J",
            "TCP_Characters_BLUFOR_UNSC_Army_Headgear_helmet_ECH43A",
            "TCP_Characters_BLUFOR_UNSC_Marines_Headgear_helmet_ECH55D",
            "TCP_Compat_ACE_Characters_BLUFOR_UNSC_Army_Headgear_helmet_CH43A",
            "TCP_Compat_ACE_Characters_BLUFOR_UNSC_Army_Headgear_helmet_ECH35J",
            "TCP_Compat_ACE_Characters_BLUFOR_UNSC_Army_Headgear_helmet_ECH43A",
            "TCP_Compat_ACE_Characters_BLUFOR_UNSC_Marines_Headgear_helmet_ECH55D"
        };
        author = "62nd STB";
    };
};

class CfgWeapons
{
    // Match ACE's Peltor passthrough while preserving TCP's hearing damage protection.
    class ItemCore;
    class TCP_H_Helmet_CH43A_Base: ItemCore
    {
        ace_hearing_hasEHP = 1;
        ace_hearing_lowerVolume = 0;
    };
    class TCP_H_Helmet_ECH35J_Base: ItemCore
    {
        ace_hearing_hasEHP = 1;
        ace_hearing_lowerVolume = 0;
    };
    class TCP_H_Helmet_ECH43A_Base: ItemCore
    {
        ace_hearing_hasEHP = 1;
        ace_hearing_lowerVolume = 0;
    };
    class TCP_H_Helmet_ECH55D_Base: ItemCore
    {
        ace_hearing_hasEHP = 1;
        ace_hearing_lowerVolume = 0;
    };
};
