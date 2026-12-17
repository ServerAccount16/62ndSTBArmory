# Project conventions

- At the start of a new task, read `docs/project-context.md` for the current state, tested behavior, deferred work, and build details. Use `docs/pbo-structure.md` for the addon inventory.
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
