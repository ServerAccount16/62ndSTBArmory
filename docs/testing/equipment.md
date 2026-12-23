# 62nd personal equipment

Load TCP and the main Armory build once. Disable any old Woodland Preview mod.

| Finish | Armor | Fabric |
| --- | --- | --- |
| NCO | Original Crimson design in Woodland crimson (#2E050A) and black | Stock TCP black uniform |
| Corpsman | Crimson, off-white stripes and blue medical emblems | Stock TCP black uniform |
| Enlisted 1 | Narrow crown stripe, paired side bands, wide crimson chest center and graphite outer panels | Stock TCP black uniform |
| Enlisted 2 | Full crimson crown and outer chest panels | Stock TCP black uniform |
| Enlisted 3 | Single helmet arc and three chest stripes | Stock TCP black uniform |
| Enlisted 4 | Opposite helmet arc, one chest stripe and crimson clips | Stock TCP black uniform |
| Woodland | Dark forest tones | Near-black olive |
| Arid | Sand, khaki and brown | Dark earth |
| Arctic | Snow, fog gray and slate | Charcoal |
| Urban | Concrete, graphite and asphalt | Near-black |
| Jungle | Deep green, olive and moss | Near-black green |
| Lunar | Dust gray, taupe and charcoal | Warm charcoal |
| Desert | Pale sand with tapered ochre and brown bands | Brown |

## Eden

In a single-player preview, leave six meters clear ahead and run one command with Local Exec. Each call replaces the previous model.

    [] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";
    ["Corpsman"] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";
    [true] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";

The first command shows Woodland. The second command shows Corpsman. Substitute any finish name in the table. The last command clears the preview. Check armor and fabric contrast under sun and shade, mirrored crimson chest markings, shoulder inserts and knee plates.

For Corpsman, use the blue visor and ODST shoulders to check the center helmet stripe, chest emblem under the nameplate, shoulder badge and contrasting shoulder colors. Check other layouts for obstruction by additional plates.

For NCO, run the preview with `["NCO"]`. Compare with `["Crimson"]` and verify both show the same base design. Confirm only NCO appears in the selector and an existing Crimson loadout still works. Reselect NCO for saves that used the retired striped NCO classes.

For Enlisted, leave room for four models and run the following command to compare 1 through 4 from left to right. Use `["Enlisted 3"]` or another numbered name to inspect one set. Check that the arcs on 3 and 4 face opposite ways and the chest markings follow the [reference lineup](../../exports/Enlisted/lineup.png).

    ["Enlisted"] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";

## Arsenal

Look for `[62nd] ECH55/D`, `[62nd] M43/D` and `[62nd] CBUU`. The default Woodland classes remain `STB_H_ECH55D_Woodland08_Blue`, `STB_V_M43D_ODST_4_Woodland08` and `STB_U_Woodland08`. Confirm an existing Woodland loadout still works after the rename. Without ACEAX, check the blue visor, ODST vest and matching Tac-Shirt including slim sleeves.

## ACE Arsenal Extended

Load ACE Arsenal Extended Core and TCP compatibility. Confirm stock Black and the original TCP uniform patterns remain available.

- ECH55/D - check all 13 finishes and seven visor colors. Toggle polarization and confirm the color and finish persist.
- M43/D - check all 13 finishes across 61 valid layouts each. Change belt, collar, shoulders, legs and arms. Try UGPS and TACPAD swaps with gauntlets. Inspect Breacher and Sharpshooter plates.
- CBUU - check the seven camo choices across 112 combinations each. Test Field Top, Tac-Shirt, tucked and untucked T-shirts, zipper, sleeves, gloves, blousing and knee pads. Check sleeve fit with gauntlets on and off.

Save and reload a loadout for each finish. Confirm the helmet, vest and uniform selections persist.
