# 62nd personal equipment

Load TCP and the main Armory build once. Disable any old Woodland Preview mod.

| Finish | Armor | Fabric |
| --- | --- | --- |
| NCO | Narrow center stripe and filled side panels in Woodland crimson (#2E050A) | Stock TCP black uniform |
| Corpsman | Crimson, bone-white stripes and crimson medical emblems | Stock TCP black uniform |
| Enlisted | Wide crown ending above the brow and crimson center chest plate | Stock TCP black uniform |
| Woodland | Dark forest tones | Near-black olive |
| Arid | Sand, khaki and brown | Dark earth |
| Arctic | Snow, fog gray and slate | Charcoal |
| Urban | Concrete, graphite and asphalt | Near-black |
| Jungle | Deep green, olive and moss | Near-black green |
| Lunar | Dust gray, taupe and charcoal | Warm charcoal |
| Desert | Cream, sand, tan and dark brown patches from [#82](https://trello.com/c/Who2jyic) | Brown |

## Eden

In a single-player preview, leave six meters clear ahead and run one command with Local Exec. Each call replaces the previous model.

    [] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";
    ["Corpsman"] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";
    [true] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";

The first command shows Woodland. The second command shows Corpsman. Substitute any finish name in the table. The last command clears the preview. Check armor and fabric contrast under sun and shade, mirrored crimson chest markings, shoulder inserts and knee plates.

Check both Enlisted ODST shoulders from the sides. The lower plates should be graphite and both upper badge insets should remain crimson. Compare with the NCO crimson lower plates.

For Corpsman, use the blue visor and ODST shoulders to check that helmet paint stops at the Enlisted brow seam, the chest emblem fits between rank and UNSC text, and only the badge inset is graphite on the bone-white shoulder. Check other layouts for obstruction by additional plates.

For NCO, run the preview with `["NCO"]`. Compare with `["Crimson"]` and verify both show the same base design. Confirm only NCO appears in the selector and an existing Crimson loadout still works. Reselect NCO for saves that used the retired striped NCO classes.

Use `["Roles"]` to compare NCO, Corpsman and Enlisted from left to right. Check that both NCO side panels are crimson and the chin recess is graphite. Compare the graphite outer chest panels on Corpsman and Enlisted. Inspect both clip tips and the lower corners of the crimson plate from below and from the sides for gaps or paint on the hardware. Check the Enlisted crown stops at the curved seam above the brow, leaving the lower bands graphite. Compare with the [texture lineup](../../exports/Enlisted/lineup.png). Use `["Enlisted"]` for the single set. Existing Enlisted 1 IDs still work. Reselect Enlisted for saves using variants 2–4.

    ["Roles"] execVM "\z\62stb\addons\62stb_equipment\lineup.sqf";

## Arsenal

Look for `[62nd] ECH55/D`, `[62nd] M43/D` and `[62nd] CBUU`. The default Woodland classes remain `STB_H_ECH55D_Woodland08_Blue`, `STB_V_M43D_ODST_4_Woodland08` and `STB_U_Woodland08`. Confirm an existing Woodland loadout still works after the rename. Without ACEAX, check the blue visor, ODST vest and matching Tac-Shirt including slim sleeves.

## ACE Arsenal Extended

Load ACE Arsenal Extended Core and TCP compatibility. Confirm stock Black and the original TCP uniform patterns remain available.

- ECH55/D - check all 10 finishes and seven visor colors. Toggle polarization and confirm the color and finish persist.
- M43/D - check all 10 finishes across 61 valid layouts each. Change belt, collar, shoulders, legs and arms. Try UGPS and TACPAD swaps with gauntlets. Inspect Breacher and Sharpshooter plates.
- CBUU - check the seven camo choices across 112 combinations each. Test Field Top, Tac-Shirt, tucked and untucked T-shirts, zipper, sleeves, gloves, blousing and knee pads. Check sleeve fit with gauntlets on and off.

Save and reload a loadout for each finish. Confirm the helmet, vest and uniform selections persist.
