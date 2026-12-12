// priority: 1000
// First startup script to load: defines constants shared across the whole pack.
// Anything written to `global` in startup_scripts is also readable from server_scripts and client_scripts.

global.PACK = {
  id: "createastralneo", // Namespace for custom items, blocks and recipes
  name: "Create Astral Neo",
};

console.info(`[${global.PACK.name}] startup scripts loaded`);
