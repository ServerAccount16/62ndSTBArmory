class RscMapControl;
class RscText;
class STB_TacpadDisplay
{
    idd = -1;
    movingEnable = 0;
    class controlsBackground
    {
        class Terrain: RscMapControl
        {
            idc = 101;
            type = 101;
            style = 48;
            x = 0;
            y = 0.14;
            w = 1;
            h = 0.86;
            scaleMin = 0.001;
            scaleMax = 10;
            scaleDefault = 0.06;
            moveOnEdges = 0;
            showCountourInterval = 0;
            onDraw = "_this call STB_TACPAD_fnc_drawMap";
        };
    };
    class controls
    {
        class Status: RscText
        {
            idc = 102;
            type = 0;
            x = 0;
            y = 0;
            w = 1;
            h = 0.14;
            style = 2;
            font = "RobotoCondensedBold";
            sizeEx = 0.107;
            shadow = 0;
            text = "TACPAD";
            colorText[] = {0.56,1,0.92,1};
            colorBackground[] = {0.015,0.053,0.078,1};
        };
    };
};

// Render the actual bevelled P3D in the watch-style object pass.
class RscTitles
{
    class STB_TacpadWatch
    {
        idd = -1;
        duration = 10;
        fadeIn = 0;
        fadeOut = 0;
        onLoad = "uiNamespace setVariable ['STB_TACPAD_watch', _this select 0]";
        onUnload = "if ((_this select 0) isEqualTo (uiNamespace getVariable ['STB_TACPAD_watch',displayNull])) then {uiNamespace setVariable ['STB_TACPAD_watch',displayNull]}";
        class objects
        {
            class Glass
            {
                type = 80;
                idc = 103;
                access = 0;
                shadow = 0;
                model = "\z\62stb\addons\62stb_compat_tcp_tacpad\screen\glass.p3d";
                x = 0.5;
                y = 0.5;
                z = 0.2;
                xBack = 0.5;
                yBack = 0.5;
                zBack = 0.2;
                inBack = 0;
                enableZoom = 0;
                zoomDuration = 0;
                waitForLoad = 0;
                direction[] = {0,1,0};
                up[] = {0,0,-1};
                scale = 1;
            };
        };
    };
};
