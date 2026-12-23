// Keep internal camo values stable for existing Arsenal presets.
#define STB_CAMO_LABELS \
    class STB_Dusk { label = "62nd Woodland"; }; \
    class STB_Arid { label = "62nd Arid"; }; \
    class STB_Arctic { label = "62nd Arctic"; }; \
    class STB_Urban { label = "62nd Urban"; }; \
    class STB_Jungle { label = "62nd Jungle"; }; \
    class STB_Lunar { label = "62nd Lunar"; }; \
    class STB_Desert { label = "62nd Desert"; };

#define STB_FINISHES \
    class camo { \
        label = "Finish"; \
        values[] = {"Black","STB_Crimson","STB_Corpsman","STB_Enlisted1","STB_Enlisted2","STB_Enlisted3","STB_Enlisted4","STB_Dusk","STB_Arid","STB_Arctic","STB_Urban","STB_Jungle","STB_Lunar","STB_Desert"}; \
        class Black { label = "Black"; }; \
        class STB_Crimson { label = "62nd NCO"; }; \
        class STB_Corpsman { label = "62nd Corpsman"; }; \
        class STB_Enlisted1 { label = "62nd Enlisted 1"; }; \
        class STB_Enlisted2 { label = "62nd Enlisted 2"; }; \
        class STB_Enlisted3 { label = "62nd Enlisted 3"; }; \
        class STB_Enlisted4 { label = "62nd Enlisted 4"; }; \
        STB_CAMO_LABELS \
    };

#define STB_GEAR(SOURCE,ITEM,FINISH) class ITEM: SOURCE { camo = #FINISH; };
#define STB_SWITCH(ROOT) class TCP_equipmentTypes: TCP_equipmentTypes { baseEquipment = #ROOT; };
#define STB_ALIAS(ROOT) ace_arsenal_uniqueBase = #ROOT;
#define STB_PARENT(ITEM,BASE,NESTED) class BASE; class ITEM: BASE { NESTED };
#define STB_EQUIPMENT class TCP_equipmentTypes;
#define STB_UNIFORM_INFO class ItemInfo;

#define STB_HELMET(ITEM,DPITEM,SOURCE,TITLE,SHELL,GLASS,CLEAR) \
    class ITEM: SOURCE { \
        author = "62nd STB"; displayName = TITLE; \
        TCP_visrClasses[] = {#ITEM, #DPITEM}; \
        hiddenSelectionsTextures[] = {SHELL, GLASS, DECALS}; \
    }; \
    class DPITEM: SOURCE##_DP { \
        author = "62nd STB"; displayName = TITLE; STB_ALIAS(ITEM) \
        TCP_visrClasses[] = {#ITEM, #DPITEM}; \
        hiddenSelectionsTextures[] = {SHELL, CLEAR, DECALS}; \
    };

#define STB_VEST(ITEM,SOURCE,TITLE,MAPS,EXTRA) \
    class ITEM: SOURCE { \
        author = "62nd STB"; displayName = TITLE; \
        hiddenSelectionsTextures[] = {MAPS}; \
        EXTRA \
    };

#define STB_BODY(BODY,SOURCE,ITEM,TOP,HANDS) \
    class BODY: SOURCE { \
        uniformClass = #ITEM; \
        hiddenSelectionsTextures[] = {TOP, HANDS}; \
    };
#define STB_UNIFORM(ITEM,SOURCE,BODY,TOP,TITLE,EXTRA) \
    class ITEM: SOURCE { \
        author = "62nd STB"; displayName = TITLE; \
        hiddenSelectionsTextures[] = {TOP}; \
        class ItemInfo: ItemInfo { uniformClass = #BODY; }; \
        EXTRA \
    };
#define STB_DEFAULT scope = 2;
#define STB_GLOVES DUSK_PANTS, "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
#define DUSK_PANTS "\z\62stb\addons\62stb_equipment\data\woodland\08\pants_co.paa"
#define TAC_TOP "\z\62stb\addons\62stb_equipment\data\woodland\08\shirt_co.paa"
#define FIELD_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\fieldtop_co.paa"
#define TEE_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\undershirt_co.paa"
#define DECALS "\TCP\characters\BLUFOR\UNSC\Army\Vests\M43A\data\camo\white\vest_M43_DecalSheet_CA.paa"

#define ARID_GLOVES ARID_PANTS, "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
#define ARID_PANTS "\z\62stb\addons\62stb_equipment\data\arid\pants_co.paa"
#define ARID_TAC_TOP "\z\62stb\addons\62stb_equipment\data\arid\shirt_co.paa"
#define ARID_FIELD_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\arid\fieldtop_co.paa"
#define ARID_TEE_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\arid\undershirt_co.paa"

#define ARCTIC_GLOVES ARCTIC_PANTS, "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
#define ARCTIC_PANTS "\z\62stb\addons\62stb_equipment\data\arctic\pants_co.paa"
#define ARCTIC_TAC_TOP "\z\62stb\addons\62stb_equipment\data\arctic\shirt_co.paa"
#define ARCTIC_FIELD_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\arctic\fieldtop_co.paa"
#define ARCTIC_TEE_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\arctic\undershirt_co.paa"

#define URBAN_GLOVES URBAN_PANTS, "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
#define URBAN_PANTS "\z\62stb\addons\62stb_equipment\data\urban\pants_co.paa"
#define URBAN_TAC_TOP "\z\62stb\addons\62stb_equipment\data\urban\shirt_co.paa"
#define URBAN_FIELD_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\urban\fieldtop_co.paa"
#define URBAN_TEE_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\urban\undershirt_co.paa"

#define JUNGLE_GLOVES JUNGLE_PANTS, "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
#define JUNGLE_PANTS "\z\62stb\addons\62stb_equipment\data\jungle\pants_co.paa"
#define JUNGLE_TAC_TOP "\z\62stb\addons\62stb_equipment\data\jungle\shirt_co.paa"
#define JUNGLE_FIELD_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\jungle\fieldtop_co.paa"
#define JUNGLE_TEE_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\jungle\undershirt_co.paa"

#define LUNAR_GLOVES LUNAR_PANTS, "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
#define LUNAR_PANTS "\z\62stb\addons\62stb_equipment\data\lunar\pants_co.paa"
#define LUNAR_TAC_TOP "\z\62stb\addons\62stb_equipment\data\lunar\shirt_co.paa"
#define LUNAR_FIELD_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\lunar\fieldtop_co.paa"
#define LUNAR_TEE_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\lunar\undershirt_co.paa"

#define DESERT_GLOVES DESERT_PANTS, "\TCP\Characters\BLUFOR\UNSC\Army\Uniforms\CBUU\data\camo\Black\CBUU_Gloves_CO.paa"
#define DESERT_PANTS "\z\62stb\addons\62stb_equipment\data\desert\pants_co.paa"
#define DESERT_TAC_TOP "\z\62stb\addons\62stb_equipment\data\desert\shirt_co.paa"
#define DESERT_FIELD_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\desert\fieldtop_co.paa"
#define DESERT_TEE_TOP "\z\62stb\addons\62stb_compat_tcp_aceax\data\desert\undershirt_co.paa"
