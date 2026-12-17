# TACPAD wrist check · Phase 0

Play Wrist-check.mp4 to see the same three seconds from two angles. Studio.blend is the rendered scene driven by the imported RTM. The inset on the wrist is a stand-in with a static symbol. The camera is an estimate of eye position. Neither view is game footage.

## Files

- source.blend is a byte-identical copy of ArmaRig_V6_4.blend from Downloads. Leave it unchanged.
- ArmaRig-IK.blend retains the control rig. Twist controls now follow the shoulders so they can drive local arm twist outside their own IK chains. Both respond and the saved rig opens without dependency cycles. Correcting evaluation changed the original right forearm roll. Older actions may need adjustment.
- Wrist-check.blend is the editable unarmed test. Forearm roll, hands and fingers are keyed directly with selected constraints muted for this clip. Use ArmaRig-IK.blend for new gestures.
- Wrist-check.rtm is a full-body RTM_0101 test with zero root motion and 67 matching OFP2 bones. The 25 rig helpers are excluded. Use a three-second duration. The 91st sample duplicates the first for looping, so the video uses 90 frames at 30 fps.
- Playback.blend uses the game bone hierarchy without IK controls. Studio.blend adds the camera, lights, materials and mock display. The RTM contains only animation.
- audit.json records the comparison of saved editable and playback studio poses. The positional error is measured at bone origins. This does not validate the Arma runtime, first-person camera, weapon poses, gesture masks or TCP device fit.

## Rebuild

Run rebuild.ps1 locally with Steam Blender 5.3.1 on E:, the 4.5 profile's Arma 3 Object Builder 2.5.1 extension and FFmpeg. This replaces generated scenes, RTM, frames, preview and audit. Save hand edits separately first. Supply source.blend from the original Downloads file on a fresh checkout. Binary artifacts and reference assets stay local.

fix.py reads the original so its two initial warnings are expected. build.py loads the repaired copy, generates the action, exports it, then uses an in-memory Blender 5 curve adapter for A3OB import. The playback skeleton restores standard rotation inheritance for the hands. No installed extension or preferences are modified. preview.py renders both cameras. audit.py reopens the saved scenes and checks all transforms. The scripts run with embedded file scripts disabled.
