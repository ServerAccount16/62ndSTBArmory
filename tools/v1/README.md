# Main V1 local test

V1 consolidation is complete at 93 mods. The release preset counts Armory once. For local testing, use the 92-entry preset plus the combined local Armory. Keep UNSC Infirmary and Walk Fix enabled separately. Further consolidation is deferred.

## Included Workshop items

- [Speshal Core](https://steamcommunity.com/sharedfiles/filedetails/?id=3283642267)
- [Animate - Rewrite](https://steamcommunity.com/sharedfiles/filedetails/?id=3283612524)
- [Breach - Rewrite](https://steamcommunity.com/sharedfiles/filedetails/?id=3283645995)
- [Animate - Radio](https://steamcommunity.com/sharedfiles/filedetails/?id=3283635033)
- [Dismount Loop  & Run Over Prevention System](https://steamcommunity.com/sharedfiles/filedetails/?id=3656397343)
- [Ladder Tweak Remastered](https://steamcommunity.com/sharedfiles/filedetails/?id=2969350304)
- [Freestyles Crash Landing](https://steamcommunity.com/sharedfiles/filedetails/?id=2231150238)
- [Brush Clearing](https://steamcommunity.com/sharedfiles/filedetails/?id=1889104923)
- [Add & Remove Map Labels](https://steamcommunity.com/sharedfiles/filedetails/?id=3110642448)
- [Zeus Subtitles & Title](https://steamcommunity.com/sharedfiles/filedetails/?id=3839476250)
- [Air Defenses PLUS](https://steamcommunity.com/sharedfiles/filedetails/?id=3806119874)
- [(UM) ACE Medical Additions](https://steamcommunity.com/sharedfiles/filedetails/?id=3759398218)
- [TLB - Interactions](https://steamcommunity.com/sharedfiles/filedetails/?id=3801718055)
- [Improved Craters](https://steamcommunity.com/sharedfiles/filedetails/?id=2886141254)

## Loading and testing

Import **62nd Main V1 Local.html** and add the local **@62nd STB Armory V1** folder. Keep Workshop Armory and the 14 entries in Credits.txt disabled. Walk Fix stays enabled. If Launcher offers Animate Rewrite as its dependency, keep the standalone copy disabled. Test tactical stances, jog, gestures and TRE, breaching and flashbangs, dismounts, ladder slide, crash landing, brush clearing, map labels and Zeus subtitles. Check client and server RPTs and late joins.

**62nd Main V1.html** keeps the existing Workshop Armory ID. Hold it for a matching release. The current Workshop version lacks the folded PBOs. Before public release, include the linked credits in the listing, check Steam dependencies and sign the Armory build. Original signatures and public keys are included for the 14 mods. No keys were installed or trusted on a server.

## Second pass

The 93-entry release preset and 92-entry local preset keep UNSC Infirmary external. Load only one V1 folder. Test air defense interception with OPTRE and First Contact, ACE treatment prompts and unconsciousness with KAT and Infirmary, TLB defusal and lockpicking, and Improved Craters alongside Deformer and late joins. The prior 97-entry release and 96-entry local pair remain under .hemttout/main-v1/test. The new pair is under .hemttout/main-v1/fold14.

Air Defenses PLUS and UM ACE Medical Additions declare APL-SA in mod.cpp. Air Defenses expressly allows credited uploads. TLB Interactions includes its APL-ND notice. Improved Craters uses the [upstream MIT notice](https://github.com/havoc-workshop/improved-craters/blob/main/LICENSE). Keep all notices and provide linked attribution.

## Original review of 20 candidates

Nine former Aux entries plus Zeus Subtitles & Title were in the first test. See Credits.txt for authors, links, source timestamps, terms and unchanged active PBOs. Inactive optional files stay excluded. Five planned removals and Hard Entry were already absent from the supplied 107-item export. Keep V0 for rollback.

| Left standalone | Reason |
|---|---|
| AI Helicopter Decelerate No Climbing, Prone with Launcher, Walk Fix, WMO, HMDs MOD | No clear public repack grant found in reviewed materials |
| Gruppe Adler Trenches | Installed LICENSE restricts public reuploads |
| No More Aircraft Bouncing | GPLv2 corresponding source packaging still needs review |
| 1 Troop Retention Lanyards | Public redistribution unconfirmed |
| Immersive Voices PLUS | Workshop permission language and historical modified version unresolved |
| Sci-fi Turret Pack | Workshop permits linked redistribution but installed mod.cpp requires permission for Steam reupload |

## Rebuild

The staging script and upstream files are local to the build machine. This Git inventory contains documentation only. On the build machine, use Python 3.11+ with `tools/v1/stage.py` and four positional arguments in order. Supply the original Main V0 HTML, !Workshop directory, clean 29-PBO HEMTT build directory and a new output directory. Review updated upstream terms and compare SHA256.txt before promoting a rebuild. Normal builds exclude this test. To roll back, disable the local folder and reload the original V0 preset.
