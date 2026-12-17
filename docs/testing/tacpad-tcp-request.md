# TCP TACPAD follow-up

Hey Kenny, thanks for the attachTo suggestion. We tried it with bone rotation on leftforearmroll. The live map shows up above the wrist, but the casing covers it as we bring it down into the bezel. We'd like to use the existing screen and keep the rest of the gauntlet as-is.

Could we try one ODST 4 TACPAD vest with just the existing screen faces exposed as a separate texture selection in the worn model? We'd assign the texture once in our own vest class config and update the UI drawn onto it. We wouldn't need to swap vest textures at runtime.

If the screen already has its own selection and UVs, could you point us to them? We can handle the test addon and cTab side.

## Test notes for the Armory

- Start with TCP_V_M43D_ODST_4_Black_TACPAD and M43D_ODST_4.p3d. Request the active screen only, with full 0-1 UVs in the first-person geometry. Keep the battery, bezel, wrist variants and existing texture slots intact.
- Verify a labelled static texture in a derived vest config, including the worn ItemInfo selections. Check that TCP equipment switching retains it.
- Then test the 1024 x 512 UI texture on that selection. Verify updates, idle appearance, multiple wearers and client isolation before expanding coverage. Worn-model UI support is unconfirmed.
