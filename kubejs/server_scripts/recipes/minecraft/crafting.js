// Vanilla crafting table / furnace recipe changes.
// Run /reload in game to apply changes.

ServerEvents.recipes((event) => {
  // Remove a recipe:
  // event.remove({ output: "minecraft:hopper" });
  //
  // Shaped recipe:
  // event.shaped("minecraft:hopper", ["A A", "ABA", " A "], {
  //   A: "minecraft:iron_ingot",
  //   B: "#c:chests",
  // }).id(id("hopper"));
  //
  // Shapeless recipe:
  // event.shapeless("4x minecraft:stick", ["#minecraft:planks", "#minecraft:planks"]).id(id("sticks"));
});
