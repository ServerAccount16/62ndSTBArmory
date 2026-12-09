# 62nd faction integration

Imported from FactionForge export `FF_62ND` (2026-12-09 15:34:43).
Source: `addons/62stb_faction`; PBO prefix: `z/62stb/addons/62stb_faction`.
Preserves faction `FF_62ND`, patch `ff_62nd_faction`, all gameplay classnames,
28 infantry classes, 36 vehicle/static entries, 33 groups, flag, loadouts,
randomization, identity, gear lock, pylons, textures and exported dependencies.
Original editable FactionForge data, gear report and README are kept beside this document.
Do not load the original standalone FactionForge PBO alongside the aux copy.

## Naming policy

Use designation, quoted popular name, then a role/weapon qualifier.
Retain mod-specific designations (TCP M12A/M12AG1/M12AG2, M831A, M274R;
Foundries M511/JT-RM2; CX-20; OPTRE AH-144S/AV-22M/OQ-40/YSS-1000-A/M112).
These mod designations are not all canonical Halo names. M901 'Mule' for the cart
and UH-144M for the medical Falcon are local invented service designations.
Static weapons keep their weapon designations without invented vehicle nicknames.

Lore cross-checks: [Warthog family](https://www.halopedia.org/M12_Warthog),
[M12A1 rocket variant](https://www.halopedia.org/M12A1_Warthog),
[Falcon family](https://www.halopedia.org/Falcon),
[B-65 Shortsword / GA-TL1 Longsword](https://www.halopedia.org/Shortsword).
The exported M12AR/M12AA labels become M12A1/M12R; B-62 becomes B-65.

## Vehicle names

| Class | Parent | Exported name | Aux name |
|---|---|---|---|
| FF_62ND_v35 | TCP_B_UNSC_A_M12A | M12A FAV 'Warthog' | M12A 'Warthog' (Unarmed) |
| FF_62ND_v36 | TCP_B_UNSC_A_M12A_LAAG_M41 | M12A LRV 'Warthog' | M12A 'Warthog' (M41 LAAG) |
| FF_62ND_v37 | TCP_B_UNSC_A_D_M12A_ALIM_M68A | M12AG1 LAAV 'Warthog' | M12AG1 'Warthog' (M68A Gauss) |
| FF_62ND_v38 | TCP_B_UNSC_A_D_M12A_ALIM_M68B | M12AG2 LAAV 'Warthog'' | M12AG2 'Warthog' (M68B Gauss) |
| FF_62ND_v39 | TCP_B_UNSC_A_M831A | M831A Troop Transport 'Warthog' | M831A 'Warthog' (Troop Transport) |
| FF_62ND_v40 | TCP_B_UNSC_A_D_M274R | M274R ULATV 'Mongoose' | M274R 'Mongoose' |
| FF_62ND_v41 | TCP_B_UNSC_A_U_LAAG_M41 | M41 LAAG | M41 LAAG (Static) |
| FF_62ND_v42 | TCP_B_UNSC_A_D_ALIM_M68A | M68A ALIM | M68A ALIM (Static) |
| FF_62ND_v43 | TCP_B_UNSC_A_D_ALIM_M68B | M68B ALIM | M68B ALIM (Static) |
| FF_62ND_v83 | DMNS_M511_Springbok_AA | M511AA - 'Springbok' | M511 'Springbok' (AA) |
| FF_62ND_v84 | DMNS_M511_Springbok_IFV | M511IFV - 'Springbok' | M511 'Springbok' (IFV) |
| FF_62ND_v85 | DMNS_M511_Springbok_MGS | M511MGS - 'Springbok' | M511 'Springbok' (MGS) |
| FF_62ND_v86 | DMNS_M511_Springbok_APC | M511 - 'Springbok' | M511 'Springbok' (APC) |
| FF_62ND_v87 | CX20_AA_B_F | CXAA-20 'Centurion' | CX-20 'Centurion' (AA) |
| FF_62ND_v88 | CX20_Combat_B_F | CXIFV-20 'Centurion' | CX-20 'Centurion' (IFV) |
| FF_62ND_v89 | CX20_MedEvac_B_F | CXMED-20 'Centurion' | CX-20 'Centurion' (MEDEVAC) |
| FF_62ND_v90 | CX20_Mule_B_F | CXM-20 'Centurion' | CX-20 'Centurion' (Cargo) |
| FF_62ND_v91 | CX20_Repair_B_F | CXR-20 'Centurion' | CX-20 'Centurion' (Repair) |
| FF_62ND_v92 | CX20_Transport_B_F | CXT-20 'Centurion' | CX-20 'Centurion' (Troop Transport) |
| FF_62ND_v93 | OPTRE_M12A1_LRV_ins | M12AR LAAV 'Warthog' | M12A1 'Warthog' (Rockets) |
| FF_62ND_v94 | OPTRE_M12R_AA_ins | M12AA LAAV 'Warthog' | M12R 'Warthog' (AA) |
| FF_62ND_v95 | OPTRE_cart | Maintenance Cart | M901 'Mule' (Maintenance Cart) |
| FF_62ND_v96 | OPTRE_UNSC_falcon_armed_S_ins | AH-144S Falcon (DAP) | AH-144S 'Falcon' (DAP) |
| FF_62ND_v97 | OPTRE_UNSC_falcon_medical | Medical Falcon | UH-144M 'Falcon' (MEDEVAC) |
| FF_62ND_v98 | OPTRE_UNSC_hornet_ins | AV-14 Hornet (Insurrectionist) | AV-14 'Hornet' |
| FF_62ND_v99 | OPTRE_AV22_Sparrowhawk | AV-22M Sparrowhawk | AV-22M 'Sparrowhawk' |
| FF_62ND_v100 | Splits_UNSC_D77_TC_Pelican | D77-TC Pelican | D77-TC 'Pelican' |
| FF_62ND_v101 | OPTRE_OQ40_Minibee_UNSC | OQ-40 'Minibee' | OQ-40 'Minibee' |
| FF_62ND_v102 | DMNS_JT_RM2_Longsword_dynamicLoadout_F | [19 - UNSC] JT-RM2 Longsword (Pylons) | GA-TL1 'Longsword' (JT-RM2) |
| FF_62ND_v103 | B_PF_Vulture_F | AC-220 Vulture | AC-220 'Vulture' |
| FF_62ND_v104 | DMNS_Shortsword_01_F | B-62 Shortsword | B-65 'Shortsword' |
| FF_62ND_v105 | OPTRE_YSS_1000_A | YSS-1000-A | YSS-1000-A 'Sabre' |
| FF_62ND_v106 | B_T_VTOL_01_armed_F | V-44 X Blackfish (Armed) | V-44 X 'Blackfish' (Gunship) |
| FF_62ND_v107 | optre_catfish_aa_f | M112 Wet Patrol Craft (AA) | M112 'Catfish' (AA) |
| FF_62ND_v108 | optre_catfish_atgm_f | M112 Wet Patrol Craft (ATGM) | M112 'Catfish' (ATGM) |
| FF_62ND_v109 | optre_catfish_gauss_f | M112 Wet Patrol Craft (Gauss) | M112 'Catfish' (Gauss) |

## Validation

Strict HEMTT checks and full aux build passed (23 PBOs). The faction PBO contains config.bin and all nine runtime scripts. Required Arma version corrected to 2.10 for EntityCreated; EventHandlers casing and equivalent SQF comparisons cleaned up. In-game acceptance remains pending.
