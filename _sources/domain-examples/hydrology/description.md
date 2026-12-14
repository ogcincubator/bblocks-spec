## Example: Hydrology Domain Profile

**Status: illustrative example.** See the [design document](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md).

Application domains can set their own entry rules for the building blocks they adopt. To do so
they profile one of the generic profiles. This example is a hypothetical hydrology community
register. It profiles the
Semantically Annotated JSON Schema Profile (`ogc.bblocks.spec.profiles.semantic-json-schema`),
so every requirement of that profile (and of the base model) still applies, and it adds:

| Requirement | JSON (`register.json`) | RDF (SHACL) |
|---|---|---|
| build on the SOSA observation model, directly or transitively | `dependsOn` | `bblocks:dependsOn+` reaches `bblocks://ogc.sosa.properties.observation` |
| be tagged for discovery as `hydrology` | `tags` | `dcat:keyword` |
| be released (`experimental` or `stable`) | `status` | `bblocks:status` |

The pattern is the same at every level. A profile adds a class and a register item class, and
shapes that hold items to stricter requirements. It never relaxes its parent's requirements. A
block that enters the hydrology register therefore also satisfies the semantic schema profile and
the base building block model, and is still a valid ISO 19135 register item.
