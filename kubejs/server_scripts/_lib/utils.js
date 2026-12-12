// priority: 1000
// Helpers shared by server scripts; loads before every other server script.

const PACK_ID = global.PACK.id;

/** Builds an ID in the pack namespace, e.g. id("foo") -> "createastralneo:foo" */
const id = (path) => `${PACK_ID}:${path}`;

/**
 * Removes all recipes that output any of the given items.
 * @param {Internal.RecipesKubeEvent} event
 * @param {string[]} outputs
 */
const removeByOutput = (event, outputs) => outputs.forEach((output) => event.remove({ output: output }));
