class CfgPatches
{
    class STB_compat_tcp_tacpad
    {
        name = "62nd STB - TCP TACPAD wrist check";
        author = "62nd STB";
        requiredVersion = 2.18;
        requiredAddons[] = {
            "A3_Anims_F_Config_Sdr", "A3_Missions_F", "A3_Map_VR", "A3_Characters_F_BLUFOR",
            "A3_Ui_F", "cba_main", "cba_common", "cba_keybinding", "TCP_Characters_BLUFOR_UNSC_Marines_Vests_M43D",
            "TCP_Characters_BLUFOR_UNSC_Army_Uniforms_CBUU", "TCP_Weapons_Equipment_TACPAD"
        };
        skipWhenMissingDependencies = 1;
        units[] = {};
        weapons[] = {};
    };
};

#include "screen\display.hpp"

class CfgMovesBasic
{
    class ManActions
    {
        STB_TacpadCheck = "";
        STB_TacpadSlow = "";
    };
    class Actions
    {
        class NoActions: ManActions
        {
            STB_TacpadCheck[] = {"STB_TacpadCheck", "Gesture"};
            STB_TacpadSlow[] = {"STB_TacpadSlow", "Gesture"};
        };
    };
};

class CfgGesturesMale
{
    class BlendAnims
    {
        // Leave locomotion, torso, camera and right arm to the active stance.
        STB_TacpadLeft[] = {
            "LeftShoulder",1, "LeftArm",1, "LeftArmRoll",1,
            "LeftForeArm",1, "LeftForeArmRoll",1, "LeftHand",1, "LeftHandRing",1,
            "LeftHandThumb1",1, "LeftHandThumb2",1, "LeftHandThumb3",1,
            "LeftHandIndex1",1, "LeftHandIndex2",1, "LeftHandIndex3",1,
            "LeftHandMiddle1",1, "LeftHandMiddle2",1, "LeftHandMiddle3",1,
            "LeftHandRing1",1, "LeftHandRing2",1, "LeftHandRing3",1,
            "LeftHandPinky1",1, "LeftHandPinky2",1, "LeftHandPinky3",1,
            "Neck",1, "Neck1",1, "Head",1
        };
    };
    class States
    {
        class HandSignalRadio;
        class STB_TacpadCheck: HandSignalRadio
        {
            file = "\z\62stb\addons\62stb_compat_tcp_tacpad\anims\wrist_check.rtm";
            mask = "STB_TacpadLeft";
            looped = 0;
            speed = 0.33333333;
            interpolationSpeed = 10;
            weaponIK = 0;
            leftHandIKCurve[] = {0};
        };
        class STB_TacpadSlow: STB_TacpadCheck
        {
            file = "\z\62stb\addons\62stb_compat_tcp_tacpad\anims\wrist_inspect.rtm";
            speed = 0.11111111;
        };
    };
};

class CfgFunctions
{
    class STB_TACPAD
    {
        class Wrist
        {
            file = "\z\62stb\addons\62stb_compat_tcp_tacpad\functions";
            class registerKey {postInit = 1;};
            class check {};
            class screen {};
            class drawMap {};
        };
    };
};

class CfgMissions
{
    class Missions
    {
        class STB_TacpadTest
        {
            briefingName = "62nd STB - TACPAD wrist test";
            directory = "z\62stb\addons\62stb_compat_tcp_tacpad\missions\WristTest.VR";
        };
    };
};
