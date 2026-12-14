# OGC Building Blocks Specification

The information model of OGC Building Blocks, expressed as a profile of the
Registered Item Model (ISO 19135:2026), with sub-profiles that set the entry
requirements for specific registers of building blocks.


A Building Blocks register *is* a register: every building block is a governed
register item with an identifier, a status and a change history. This repository
models the building block information model as a **profile of the
[Registered Item Model](https://ogcincubator.github.io/registered-item-model/)**,
so that the metadata in any `register.json` can be read as ISO 19135 register
metadata through a JSON-LD context.

Sub-profiles add the requirements a building block must meet to enter a particular
register: a register of **OGC specifications**, a register of reusable
**OGC API Common components**, and **semantically annotated JSON Schema** blocks.
Application domains may profile these further; a hydrology example is included.

See [the design document](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md).
**Status: design stubs, for discussion.**


## Building Blocks

### `ogc.bblocks.spec.bblock-model` — Building Block Information Model

**Type:** schema

The information model of an OGC Building Block, expressed as a profile of the Registered Item Model (ISO 19135:2026): every building block is a governed register item, and register.json metadata maps onto register item metadata through a JSON-LD context.

### `ogc.bblocks.spec.profiles.api-common-component` — OGC API Common Component Profile

**Type:** schema

Entry requirements for a register of reusable OGC API components (paths, parameters, headers, responses, schemas) that OGC API Common could maintain for other OGC API Standards to reuse.

### `ogc.bblocks.spec.profiles.semantic-json-schema` — Semantically Annotated JSON Schema Profile

**Type:** schema

Entry requirements for JSON Schema building blocks whose data has defined meaning: a JSON-LD context, and either an ontology declared by the block or a dependency (direct or transitive) on a block that declares one.

### `ogc.bblocks.spec.profiles.specification` — OGC Specification Building Block Profile

**Type:** schema

Entry requirements for a register of building blocks that define OGC specifications (Standards and their parts): ModSpec requirements and conformance classes, a published source document, a version, and the building blocks the specification is assembled from.

### `ogc.bblocks.spec.domain-examples.hydrology` — Example: Hydrology Domain Profile

**Type:** schema

An illustrative application domain profile: the entry requirements a hydrology community might set for its own register of building blocks, on top of the semantically annotated JSON Schema profile.

