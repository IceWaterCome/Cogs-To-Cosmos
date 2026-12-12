# kubejs/

| Folder | Purpose | How to reload |
| --- | --- | --- |
| `startup_scripts/` | Register items, blocks, fluids; modify existing item properties | Restart the game |
| `server_scripts/` | Recipes, tags, loot tables, events | `/reload` |
| `client_scripts/` | Tooltips, JEI display | `F3 + T` |
| `assets/` | Textures, models, lang files (works like a resource pack) | `F3 + T` |
| `data/` | Raw JSON data (works like a data pack) | `/reload` |

Conventions:

- One folder per mod, e.g. `server_scripts/recipes/create/`, `server_scripts/recipes/minecraft/` (following ATM-10).
- Custom content uses the `createastralneo` namespace (`global.PACK.id` in `startup_scripts/_init.js`).
- Give every recipe you add a fixed ID with `.id(id("..."))` so saves and JEI bookmarks stay stable.
- A `// priority: N` header controls load order; higher loads first. Helpers in `_lib/` use 1000.
- While writing scripts, enable ProbeJS (optional mod) and run `/probejs dump` in game to generate typings.
