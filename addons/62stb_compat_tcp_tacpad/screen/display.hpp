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
