// Registers custom items.
// Textures go in kubejs/assets/cogstocosmos/textures/item/<name>.png
// Display names go in kubejs/assets/cogstocosmos/lang/*.json
//
// Changes require a game restart (startup scripts cannot be reloaded with /reload).

StartupEvents.registry("item", (event) => {
  // Examples (uncomment to enable):
  // event.create("cogstocosmos:andesite_alloy_sheet");
  //
  // event.create("cogstocosmos:incomplete_rocket_part", "create:sequenced_assembly");
});
