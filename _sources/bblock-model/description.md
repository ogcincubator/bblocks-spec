## Building Block Information Model

**Status: design stub.** See the [design document](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md).

A Building Blocks register is a register in the sense of ISO 19135:2026. Each building block is a
**register item**: it has an identifier, a status, a version and a change history, and it is governed
by whoever manages the register that publishes it.

This block defines that relationship as a **profile of the
[Registered Item Model](https://ogcincubator.github.io/registered-item-model/) (RIM)**:

- `bblocks:BBlock` is a sub-class of `rim:RegisterItem`.
- The schema describes one entry of a `register.json` (the fields of `bblock.json`, as published).
- The JSON-LD context maps those fields onto RIM and the existing `bblocks:` vocabulary that the
  postprocessor already emits in `bblocks.ttl`.
- The semantic uplift derives the RIM management metadata that `register.json` does not state directly:
  the object identifier, the register item class, and the ISO 19135 validity and publication status
  that correspond to the building block `status`.

| `register.json` field | RDF property | Notes |
|---|---|---|
| `itemIdentifier` | `rim:functionalIdentifier` | The item IRI is `bblocks://{itemIdentifier}`; `rim:objectIdentifier` is that IRI |
| `name` / `abstract` / `description` | `dct:title` / `dct:abstract` / `dct:description` | |
| `status` | `bblocks:status` | Mapped to `rim:validityStatus` + `rim:publicationStatus` by uplift |
| `itemClass` | `bblocks:itemClass` | The *technical kind* of block. Not `rim:itemClass`, which is the governance class (see below) |
| `version` / `dateTimeAddition` / `dateOfLastChange` | `dct:hasVersion` / `dct:created` / `dct:modified` | |
| `dependsOn` / `isProfileOf` | `bblocks:dependsOn` / `prof:isProfileOf` | |
| `predecessor` / `successor` | `rim:supersedes` / `rim:supersededBy` | |
| `schema` / `ldContext` / `ontology` | `bblocks:hasSchema` / `bblocks:hasJsonLdContext` / `bblocks:hasOntology` | Proposed terms |
| `requirementClasses` / `conformanceClasses` | `bblocks:requirementClass` / `bblocks:conformanceClass` | Proposed terms |
| `sources` / `tags` | `dct:source` / `dcat:keyword` | |

### Two kinds of "item class"

`bblock.json` already has an `itemClass` field (`schema`, `api`, `parameter`, `model`, ...). That is
the **technical kind** of a block. In RIM, `rim:itemClass` is the **register item class**: the unit to
which a register attaches its acceptance rules. A building block's register item class is set by the
register (profile) it enters. A block of any technical kind (`bblocks:itemClass`) might enter the
specification register (`rim:itemClass bbspec:specificationItemClass`). This block assigns
`bblocks:buildingBlockItemClass` when no profile assigns a narrower one.
