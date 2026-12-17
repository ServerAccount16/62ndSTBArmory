# TACPAD native attachment test

Restart Arma with the full `.hemttout/build` Armory mod and its dependencies. Disable the old standalone TACPAD test to avoid loading duplicate classes.

1. Open Singleplayer > Scenarios > **62nd STB - TACPAD wrist test** or equip the TCP M43D ODST 4 Black TACPAD variant with TCP_TACPAD assigned in the GPS slot. Stand or crouch on foot, unarmed. Only the VR test equips the loadout.
2. Tap **Ctrl+Alt+T** for the nine-second check. Face level, then turn and look down. **Ctrl+Shift+T** runs the short check. The raised housing appears during the hold without a separate opening animation.
3. **Ctrl+Shift+Y** advances one step. Modes persist for the mission.
   1. Mounted map at 66 mm. Check for space below the frame and overlap with the hinge.
   2. Low mount at 61 mm.
   3. High mount at 71 mm.
   4. Original bare 75 mm map confirmed in the 13:51:24 screenshot.
   5. Bare hinge map at 34 mm with 30 mm more outward clearance than the previous hinge test.
4. Compare first person and a third-person side view. Capture the lower corners and the two mounting tabs if possible. Check movement and cleanup on lowering or interruption. The object is local to the wearer.

The script checks the worn model's Memory selections and binds to the first usable left forearm or hand candidate. It measures the native coordinate frame once during the hold. The initial screen center is an estimate. Inspect the RPT for [STB TACPAD] native3 lines (mode numbers 0-4 correspond to labels 1-5) with memory names, chosen bone, offset, attachment status, projected corners, UI state and recent draw flag. Attachment and display creation alone do not prove visibility.

Regenerate the plate, glass and housing meshes using tools/tacpad/build_glass.py and the slow animation using tools/tacpad/build_inspection.py. Fit 8 is preserved on codex/tacpad-fit8.
