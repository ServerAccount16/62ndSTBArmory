# TACPAD wrist test

Load CBA_A3, The Cole Protocol and their required mods. In the Arma launcher use Mods → Local mod and select either `.hemttout/standalone/@62nd TACPAD Test` or the full `.hemttout/build` folder. Both include the same PBO. Both builds contain the revision 3 gesture and Phase 2 screen prototype. Restart Arma to reload the PBO. Refresh it from the full build after changes.

1. Open Singleplayer → Scenarios → **62nd STB - TACPAD wrist test**. The VR mission equips a disposable unarmed player with the TCP urban slim-sleeve uniform, `TCP_V_M43D_ODST_4_Black_TACPAD` and assigned `TCP_TACPAD`. It begins in first person.
2. Face level and press **Ctrl+Shift+T** for the three-second check. Use **Ctrl+Alt+T** or the VR scroll menu for nine-second slow playback. The key is under Configure Addons in the controls menu, category **62nd STB - TACPAD**.
3. Keep the view level for the first pass and check whether all four screen corners are visible at the midpoint. Then look down to compare the angle. Note which edge of the screen the pad approaches, whether the hand clips the chest, and whether you need to look down. Look for the live map and grid/heading strip during the steady hold (seconds 1–8 in inspection mode). Confirm the stock glass returns when the wrist lowers, in third person and if the gesture is interrupted.
4. Check the visor gap and fingertip height from the side in third person. Repeat crouched if possible. Let the arm return fully between runs. A first-person screenshot near the middle of slow playback is useful for alignment.

The keyboard shortcut also works outside the scenario while unarmed, standing or crouched on foot, with a TCP M43D vest ending in `_TACPAD` and the TACPAD assigned. An ordinary GPS or UGPS variant is excluded. The addon does not replace gear outside the test scenario.

If the scenario is missing, check for `STB_compat_tcp_tacpad` under CfgPatches and verify the required mods. In a disposable Eden preview with matching gear, run `[true] call STB_TACPAD_fnc_check;` locally to bypass the keybind. Search the latest Arma RPT for `[STB TACPAD]` to compare the requested and actual gesture at its midpoint. No multiplayer or armed behavior is certified.

## Phase 2 alignment

Fit 8 keeps the 3D watch and relative forearm binding. The default filter follows large changes immediately and smooths tremor. Begin level at normal zoom because the initial pose sets the reference.

1. Tap **Ctrl+Alt+T**. During seconds 1-8 repeat a quick up/down turn and a left/right reversal. Pause briefly after each. Check for trailing edges, exposed stock graphics and size changes.
2. Tap **Ctrl+Shift+Y** to compare the Fit 7 speed-limited filter on the same binding. Both modes follow the forearm. Tap again to restore responsive tracking. The setting persists for the mission.
3. Check the short gesture, interruption, third person and lowering the arm. The display should clear outside the hold.

Slow checks log [STB TACPAD] fit8 at up to 10 Hz. Compare legacy=false with legacy=true. Sample contains projected center, width and roll. Motion contains relative translation, scale and roll after filtering. Invalid projections hide the glass.

Local calibration uses normalized horizontal and vertical position, distance and model scale.

    STB_TACPAD_watchFit = [0.519,0.662,0.20,1.105];

Regenerate the glass with tools/tacpad/build_glass.py after changing dimensions or texture name. Regenerate the slow clip with tools/tacpad/build_inspection.py if the gesture changes.
