# Project conventions

- At the start of a new task, read `docs/project-context.md` for the current state, tested behavior, deferred work, and build details. Use `docs/pbo-structure.md` for the addon inventory.
- Check the live [62nd S-4 Trello board](https://trello.com/b/BMGRQ8Ks/62nd-s-4) at the start of every task, including planning and recommendations. Read relevant cards, comments, checklists and attachments. Use board priorities alongside the user's latest instructions and project notes.
- Keep Trello current as work progresses. Before finishing each task, update the relevant cards with actual progress, blockers, testing and status changes, then verify the updates. Use Awaiting Testing for builds pending gameplay checks. Distinguish solo and multiplayer results. Do not mark work Completed on build validation alone or move cards merely discussed. If Trello is unavailable, report what could not be checked or synced.
- Keep these context documents current when completing a task; distinguish build validation from user-confirmed in-game results.

- Build with HEMTT. Keep one cohesive feature per direct child of `addons/`, with its own config and PBO prefix.
- Design new and reworked features so they can be extracted into standalone Workshop mods with minimal changes. Keep feature code/assets local; declare actual external dependencies; avoid unnecessary dependencies on `STB_main` or unrelated Armory features. Shared Armory dependencies are acceptable when needed.
- Prefer separate compatibility addons for distinct integrations, such as TCP/ACE explosives and TCP/ACE HuntIR. Do not split individual files into PBOs without a feature-level reason.
- Preserve gameplay classnames during structural refactors unless a migration is intentional.
- Leave AFL components unchanged unless explicitly requested.
- Broad aircraft, supply-inventory, player-balance, and static-balance reworks are deferred. The TCP pod visuals and Foundries attachment offset are implemented and user-tested; preserve them during unrelated work.
- Future personal armor work should use an unambiguous name such as `62stb_equipment` (helmets/vests), not `62stb_armor`.
- Balance primarily against The Cole Protocol (TCP). Prefer verified installed TCP equivalents for armor, component protection, weapons, ammunition, and other balance values; use vanilla when no suitable TCP equivalent exists. Preserve weapon roles rather than equating differently functioning weapons solely by name. Record references and deviations. Do not restore the removed vehicle overrides automatically.
- Historical equipment configs live in `docs/reference/personal_equipment`; they are reference material, not build inputs.
