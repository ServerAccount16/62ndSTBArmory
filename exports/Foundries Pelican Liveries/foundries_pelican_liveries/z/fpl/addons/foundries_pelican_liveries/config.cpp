class CfgPatches
{
	class foundries_pelican_liveries
	{
		name = "Foundries Pelican Liveries";
		author = "Wombat & Weber";
		requiredVersion = 2.18;
		requiredAddons[] = {"Splits_Vehicles_Air_Pelican"};
		units[] = {};
		weapons[] = {};
	};
};
class CfgVehicles
{
	class B_Heli_Transport_01_F;
	class Splits_Pelican_base: B_Heli_Transport_01_F
	{
		class textureSources
		{
			class Pelican_police
			{
				displayName = "Police";
				textures[] = {"\z\fpl\addons\foundries_pelican_liveries\data\police\body_co.paa","\z\fpl\addons\foundries_pelican_liveries\data\police\wings_and_gear_co.paa","\z\fpl\addons\foundries_pelican_liveries\data\police\weaponry_co.paa"};
				materials[] = {"\z\fpl\addons\foundries_pelican_liveries\data\police\body.rvmat","\z\fpl\addons\foundries_pelican_liveries\data\police\wings_and_gear.rvmat","\z\fpl\addons\foundries_pelican_liveries\data\police\weaponry.rvmat"};
				factions[] = {};
			};
			class Pelican_search_and_rescue
			{
				displayName = "Search and Rescue";
				textures[] = {"\z\fpl\addons\foundries_pelican_liveries\data\search_and_rescue\body_co.paa","\z\fpl\addons\foundries_pelican_liveries\data\search_and_rescue\wings_and_gear_co.paa","\z\fpl\addons\foundries_pelican_liveries\data\search_and_rescue\weaponry_co.paa"};
				materials[] = {"\z\fpl\addons\foundries_pelican_liveries\data\search_and_rescue\body.rvmat","\z\fpl\addons\foundries_pelican_liveries\data\search_and_rescue\wings_and_gear.rvmat","\z\fpl\addons\foundries_pelican_liveries\data\search_and_rescue\weaponry.rvmat"};
				factions[] = {};
			};
			class Pelican_standard
			{
				displayName = "Standard";
				textures[] = {"\z\fpl\addons\foundries_pelican_liveries\data\standard\body_co.paa","\z\fpl\addons\foundries_pelican_liveries\data\standard\wings_and_gear_co.paa","\z\fpl\addons\foundries_pelican_liveries\data\standard\weaponry_co.paa"};
				materials[] = {"\z\fpl\addons\foundries_pelican_liveries\data\standard\body.rvmat","\z\fpl\addons\foundries_pelican_liveries\data\standard\wings_and_gear.rvmat","\z\fpl\addons\foundries_pelican_liveries\data\standard\weaponry.rvmat"};
				factions[] = {};
			};
			class UNSC_H2_General
			{
				materials[] = {"\Foundries\Splits_Vehicles\Pelican\data\body.rvmat","\Foundries\Splits_Vehicles\Pelican\data\wings_and_gear.rvmat","\Foundries\Splits_Vehicles\Pelican\data\weaponry.rvmat"};
			};
			class UNSC_H2_General_winter
			{
				materials[] = {"\Foundries\Splits_Vehicles\Pelican\data\body.rvmat","\Foundries\Splits_Vehicles\Pelican\data\wings_and_gear.rvmat","\Foundries\Splits_Vehicles\Pelican\data\weaponry.rvmat"};
			};
			class UNSC_HW2_General_winter
			{
				materials[] = {"\Foundries\Splits_Vehicles\Pelican\data\body.rvmat","\Foundries\Splits_Vehicles\Pelican\data\wings_and_gear.rvmat","\Foundries\Splits_Vehicles\Pelican\data\weaponry.rvmat"};
			};
			class UNSC_HW2_General
			{
				materials[] = {"\Foundries\Splits_Vehicles\Pelican\data\body.rvmat","\Foundries\Splits_Vehicles\Pelican\data\wings_and_gear.rvmat","\Foundries\Splits_Vehicles\Pelican\data\weaponry.rvmat"};
			};
			class UNSC_HW2_General_grey
			{
				materials[] = {"\Foundries\Splits_Vehicles\Pelican\data\body.rvmat","\Foundries\Splits_Vehicles\Pelican\data\wings_and_gear.rvmat","\Foundries\Splits_Vehicles\Pelican\data\weaponry.rvmat"};
			};
			class UNSC_H2_General_grey
			{
				materials[] = {"\Foundries\Splits_Vehicles\Pelican\data\body.rvmat","\Foundries\Splits_Vehicles\Pelican\data\wings_and_gear.rvmat","\Foundries\Splits_Vehicles\Pelican\data\weaponry.rvmat"};
			};
		};
	};
};
