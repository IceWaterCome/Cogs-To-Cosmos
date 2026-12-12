// Registers custom items.
// Textures go in kubejs/assets/createastralneo/textures/item/<name>.png
// Display names go in kubejs/assets/createastralneo/lang/*.json
//
// Changes require a game restart (startup scripts cannot be reloaded with /reload).

StartupEvents.registry("item", (event) => {
  // Examples (uncomment to enable):
  // event.create("createastralneo:andesite_alloy_sheet");
  //
  // event.create("createastralneo:incomplete_rocket_part", "create:sequenced_assembly");
});
