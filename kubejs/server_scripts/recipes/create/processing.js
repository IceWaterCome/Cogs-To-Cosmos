// Create machine recipes (requires the KubeJS Create mod).
// Reference: https://github.com/KubeJS-Mods/KubeJS-Create

ServerEvents.recipes((event) => {
  const { create } = event.recipes;

  // Crushing:
  // create.crushing(["2x minecraft:gravel", CreateItem.of("minecraft:flint", 0.25)], "minecraft:cobblestone")
  //   .id(id("crushing/cobblestone"));
  //
  // Mixing (heated):
  // create.mixing("create:andesite_alloy", ["minecraft:andesite", "minecraft:iron_nugget"]).heated()
  //   .id(id("mixing/andesite_alloy"));
  //
  // Sequenced assembly:
  // create.sequenced_assembly(["create:precision_mechanism"], "create:golden_sheet", [
  //   create.deploying("createastralneo:incomplete_rocket_part", ["createastralneo:incomplete_rocket_part", "create:cogwheel"]),
  //   create.pressing("createastralneo:incomplete_rocket_part", "createastralneo:incomplete_rocket_part"),
  // ]).transitionalItem("createastralneo:incomplete_rocket_part").loops(3)
  //   .id(id("sequenced_assembly/precision_mechanism"));
});
