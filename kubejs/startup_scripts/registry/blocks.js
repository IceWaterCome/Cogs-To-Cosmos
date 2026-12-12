// Registers custom blocks.
// Textures go in kubejs/assets/createastralneo/textures/block/<name>.png

StartupEvents.registry("block", (event) => {
  // Example:
  // event
  //   .create("createastralneo:meteorite_stone")
  //   .soundType("stone")
  //   .hardness(3.0)
  //   .resistance(6.0)
  //   .requiresTool(true)
  //   .tagBlock("minecraft:mineable/pickaxe")
  //   .tagBlock("minecraft:needs_iron_tool");
});
