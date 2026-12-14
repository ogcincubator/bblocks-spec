# Design: the Building Blocks information model as a profile of the Registered Item Model

**Status:** draft for discussion. Design and building block stubs only (2026-12-14).

## 1. Purpose

A Building Blocks register is a register. Each building block has an identifier, a status, a
version and a history. Someone decides what goes in, and other things depend on it staying
stable. Until now those governance facts have been implicit in `bblock.json` conventions and
postprocessor behaviour.

This repository makes them explicit:

1. **The building block information model is a profile of the
   [Registered Item Model](https://ogcincubator.github.io/registered-item-model/) (RIM).** RIM is
   the ISO 19135:2026 register model, published as building blocks. Every building block is a
   `rim:RegisterItem`. Any `register.json` can be read as ISO 19135 register metadata through a
   JSON-LD context, with no change to the JSON.
2. **Registers of building blocks are themselves profiles.** A register sets entry requirements.
   For example, a register of OGC specifications needs ModSpec conformance classes, and a register
   of reusable API components needs traceability to an OGC API Standard. Those requirements are
   written as a profile of the information model, in JSON Schema and SHACL.
3. **Application domains profile further.** A domain can add its own constraints for the building
   blocks it adopts, without forking anything.

## 2. Profile hierarchy

```mermaid
graph BT
  RIM["ogc.rim.core-ontology<br/><i>Registered Item Model (ISO 19135:2026)</i>"]
  BB["ogc.bblocks.spec.bblock-model<br/><b>Building Block Information Model</b>"]
  SPEC["profiles.specification<br/>Register of OGC specifications"]
  API["profiles.api-common-component<br/>OGC API Common component register"]
  SEM["profiles.semantic-json-schema<br/>Semantically annotated JSON Schema"]
  HYD["domain-examples.hydrology<br/><i>Example domain profile</i>"]
  BB -- isProfileOf --> RIM
  SPEC -- isProfileOf --> BB
  API -- isProfileOf --> BB
  SEM -- isProfileOf --> BB
  HYD -- isProfileOf --> SEM
```

| Block | Class | Register item class | Role |
|---|---|---|---|
| [`bblock-model`](../_sources/bblock-model) | `bblocks:BBlock` ⊑ `rim:RegisterItem` | `bblocks:buildingBlockItemClass` | Base: what every building block is |
| [`profiles/specification`](../_sources/profiles/specification) | `bbspec:SpecificationBBlock` | `bbspec:specificationItemClass` | Register of **specifications** |
| [`profiles/api-common-component`](../_sources/profiles/api-common-component) | `bbapi:ApiComponentBBlock` | `bbapi:apiComponentItemClass` | Register of **lower-level reusable components** |
| [`profiles/semantic-json-schema`](../_sources/profiles/semantic-json-schema) | `bbsem:SemanticSchemaBBlock` | `bbsem:semanticSchemaItemClass` | Cross-cutting quality profile: **meaningful** schemas |
| [`domain-examples/hydrology`](../_sources/domain-examples/hydrology) | `hydrobb:HydrologyBBlock` ⊑ `bbsem:SemanticSchemaBBlock` | `hydrobb:hydrologyItemClass` | Example **domain** profile |

Each profile only adds requirements. Data valid for a profile is valid for every block above it.
For example, a block that enters the hydrology register is also a valid semantically annotated
schema block, a valid building block, and a valid ISO 19135 register item.

## 3. The base model: a building block as a register item

### 3.1 Mapping `register.json` to RIM

The [base block](../_sources/bblock-model) takes **one `register.json` entry, unchanged**, as its
data. A JSON-LD context and two semantic-uplift steps turn it into RIM.

| `register.json` | RDF | How |
|---|---|---|
| `itemIdentifier` | `rim:functionalIdentifier` | context |
| *(none)* | item IRI `bblocks://{itemIdentifier}` | uplift (jq). This is the same IRI the postprocessor already uses in `bblocks.ttl` |
| *(none)* | `rim:objectIdentifier` = the item IRI | uplift (SPARQL) |
| `status` | `bblocks:status` → OGC status concept | context |
| *(none)* | `rim:validityStatus`, `rim:publicationStatus` | uplift, from `status` (§3.3) |
| `itemClass` | `bblocks:itemClass` → `https://www.opengis.net/def/bblocks/item-class/{kind}` | context |
| *(none)* | `rim:itemClass` | uplift: the default, or the class asserted by the register's profile (§3.2) |
| `name`, `abstract`, `description` | `dct:title`, `dct:abstract`, `dct:description` | context |
| `version`, `dateTimeAddition`, `dateOfLastChange` | `dct:hasVersion`, `dct:created`, `dct:modified` | context |
| `dependsOn`, `isProfileOf` | `bblocks:dependsOn`, `prof:isProfileOf`. Both are sub-properties of `rim:relatedItem` | context |
| `predecessor`, `successor` | `rim:supersedes`, `rim:supersededBy` | context |
| `schema`, `ldContext`, `ontology` | `bblocks:hasSchema`, `bblocks:hasJsonLdContext`, `bblocks:hasOntology` | context (proposed terms) |
| `requirementClasses`, `conformanceClasses` | `bblocks:requirementClass`, `bblocks:conformanceClass` | context (proposed terms) |
| `sources`, `tags` | `dct:source` (labelled), `dcat:keyword` | context |

Terms the postprocessor already emits (`bblocks:BBlock`, `bblocks:status`, `bblocks:dependsOn`,
`prof:isProfileOf`, `dct:*`) are reused unchanged. This keeps the model consistent with the
`bblocks.ttl` that every register already publishes.

### 3.2 Two meanings of "item class"

`bblock.json` `itemClass` (`schema`, `api`, `parameter`, `model`, ...) is the **technical kind** of
a block. RIM `rim:itemClass` is the **register item class**: the unit a register attaches
acceptance rules to. These are different axes:

- A `parameter` block might enter the API component register.
- An `api` block might enter the specification register.
- A `schema` block might enter both the API component register and a domain register.

The model therefore maps the bblock field to `bblocks:itemClass`. It leaves `rim:itemClass` to be
asserted **by the register a block enters**. The base model supplies a default,
`bblocks:buildingBlockItemClass`, and each profile replaces it with its own.

A consequence is that the same building block in two registers is two register items. ISO 19135
handles this through the concept plane: both items `rim:realizes` the same `rim:ConceptVersion`.
See open question Q4.

### 3.3 Status mapping (provisional)

| `status` | `rim:validityStatus` | `rim:publicationStatus` |
|---|---|---|
| `stable`, `experimental` | valid | published |
| `under-development`, `submitted`, `reserved` | valid | unpublished |
| `superseded`, `retired` | invalid | published (kept visible for traceability) |
| `invalid` | invalid | unpublished |

Here "published" means *released for use*, not *visible in register.json*. See Q2.

## 4. The profile pattern

Every profile in this repository follows the same pattern. A domain profile should follow it too.

| Part | File | Purpose |
|---|---|---|
| Metadata | `bblock.json` | `isProfileOf` the parent. `rdfType` is the profile class |
| JSON requirements | `schema.yaml` | `allOf: [ $ref: bblocks://<parent>, {stricter constraints} ]`. Checks what a single entry can show on its own |
| Classes | `ontology.ttl` | Profile class ⊑ parent class. A `rim:RegisterItemClass` that is `rim:validatedBy` the profile shape. Optionally a `rim:RegisterSpecification` |
| Graph requirements | `shapes.shacl` | Shapes on the profile class. A second shape on the item class checks the reverse direction: every item of that class is of the profile class. Graph-level rules go here (for example "some dependency declares an ontology") |
| Spec closure | `closure.ttl` | Typing of the profile's item class, needed for `sh:class` checks |
| Register entry | `semantic-uplift.yaml` + `uplift/enter-register.sparql` | Re-runs the ancestors' steps, then replaces the parent's `rim:itemClass` with this profile's and adds the profile class |
| Examples | `examples.yaml`, `examples/`, `tests/*-fail.json` | At least one passing entry, and one negative test per key requirement |

**JSON Schema or SHACL?** JSON Schema checks what can be seen in one `register.json` entry: a
field is present, a value is in an enum, a URI matches a pattern. SHACL checks the same things on
the RDF, so that a register loaded into a triple store can be validated. SHACL also checks what
needs the graph: transitive dependencies, and what the dependencies declare. Two negative tests are
deliberately valid JSON that only SHACL rejects:
[`semantic-json-schema/tests/no-ontology-fail.json`](../_sources/profiles/semantic-json-schema/tests/no-ontology-fail.json)
and [`hydrology/tests/no-sosa-fail.json`](../_sources/domain-examples/hydrology/tests/no-sosa-fail.json).

**The register asserts membership.** A `register.json` entry does not say which register's rules
it is meant to meet. The profile's uplift step asserts membership (class and item class), and the
profile's shapes then test whether the entry qualifies. In operation this assertion would come from
the register's own configuration (Q5).

## 5. The profiles

### 5.1 Specifications

A **register of OGC specifications**. Each item is a Standard, or a part of one, governed by a
Standards Working Group under the OGC Technical Committee. It is assembled from lower-level blocks.
Entry requires:

- ModSpec requirements classes and conformance classes under `http://www.opengis.net/spec/`
- a cited source document
- a version
- at least one `dependsOn`
- a lifecycle status (not `reserved`, `submitted` or `invalid`)

A second example records the register's own governance as a `rim:Register`, with its
register specification, owner, control body and proposer.

### 5.2 OGC API Common as a register of reusable components

OGC API Common is treated as a **register of lower-level building blocks**. The paths, parameters,
headers, responses and schemas in it are reused by every other OGC API Standard. Entry requires:

- an OpenAPI-level kind
- release status (`experimental` or `stable`, or `superseded`/`retired` kept for history)
- at least one conformance class of an OGC API Standard (`http://www.opengis.net/spec/ogcapi-…`)
- a published schema

The contrast with §5.1 is the point of the design. The **specification register** governs coarse
units with ModSpec traceability and SWG accountability. The **component register** governs
fine-grained, reusable units whose main promise is stability for reusers. RIM represents this as
`rim:definesSubstantiveChange` on each register specification.

### 5.3 Semantically annotated JSON Schema

A cross-cutting profile for schema blocks whose data has defined meaning. Entry requires:

- a schema
- a JSON-LD context
- **either** an ontology declared by the block, **or** a dependency, direct or transitive (`bblocks:dependsOn+`), on a block that declares one

JSON Schema can only check that `ontology` or `dependsOn` is present. SHACL checks that the
dependency chain really reaches an ontology. In the examples, the facts about dependencies come
from a SHACL closure. In operation they would come from the register graph (`bblocks.ttl` of this
register and its imports; Q6).

### 5.4 Application domain profiles: the hydrology example

A domain profiles whichever generic profile fits. The hypothetical hydrology register profiles
§5.3 and adds:

- the block must build on the SOSA observation block (`dependsOn+` reaches `bblocks://ogc.sosa.properties.observation`)
- the block must be tagged `hydrology`
- the block must be released (`experimental` or `stable`)

The domain owns its register and its control body. Its entries are still building blocks and
ISO 19135 register items, so they can be queried alongside OGC's own registers.

To write a domain profile:

1. Copy `_sources/domain-examples/hydrology`.
2. Point `isProfileOf` and the schema `$ref` at the parent profile.
3. Add a class (⊑ the parent's class) and a register item class.
4. Write the JSON Schema and SHACL constraints.
5. Chain the uplift steps: base, then each ancestor profile, then your own.
6. Add a passing example and a negative test for each requirement.

## 6. Publication

The register now uses the **gh-pages branch** deployment of `bblocks-postprocess`.
`bblocks-config.yaml` sets `deploy.mode: branch` and `deploy.branch: gh-pages`, and `build/` is
git-ignored on `master`. After the first workflow run creates the branch, set the repository's
Pages source to "Deploy from a branch", `gh-pages`, `/ (root)`.

Identifiers use the prefix `ogc.bblocks.spec.`. The base imports the published RIM register
(`https://ogcincubator.github.io/registered-item-model`, identifiers `ogc.rim.*`).

## 7. Implementation notes from building the stubs

- **Semantic-uplift steps are not inherited** through `isProfileOf` or a `bblocks://` schema
  `$ref`. Contexts, shapes and closures are inherited. Each profile's `semantic-uplift.yaml`
  therefore references its ancestors' step files explicitly. All steps are idempotent and
  conditional on the parent's item class, so this is safe if inheritance is added later.
  Candidate postprocessor feature: inherited uplift steps.
- **Term/value collision under `@vocab`.** `"itemClass": "schema"` expanded to the *term*
  `schema` (→ `bblocks:hasSchema`). Coded values therefore use a property-scoped `@base` with
  `"@type": "@id"`, not `@vocab`.
- **`bblocks://` IRIs** work as absolute IRIs in JSON-LD. They cannot be used as an `@base` for
  relative resolution, which is why the item IRI is set by a jq step.
- RIM's core shapes use `sh:class rim:ValidityStatus` and similar. The base block's `closure.ttl`
  types the status concepts, because RIM declares no closure for them.

## 8. Open questions

| # | Question |
|---|---|
| Q1 | **Namespace authority.** New terms (`bblocks:hasSchema`, `bblocks:hasOntology`, `bblocks:requirementClass`, `bblocks:itemClass`, the `item-class/` scheme) are proposed in the existing `https://www.opengis.net/def/bblocks/` namespace. Profile namespaces are under `…/bblocks/profile/`. Both need OGC-NA agreement. |
| Q2 | **Status mapping** (§3.3). Is `under-development` "unpublished"? Should `superseded` stay valid in ISO 19135 terms? |
| Q3 | **`rim:inRegister`.** `register.json` gives a register *label* (`register`), not an IRI. The register's base URL is the natural IRI. It could be injected per register rather than per entry. |
| Q4 | **One block, several registers.** Should membership of several registers be modelled as several register items realising one `rim:ConceptVersion`, or as one item whose `rim:itemClass` cardinality RIM relaxes? |
| Q5 | **Declaring a register's profile.** Proposed: a register declares the profile(s) its entries must meet, for example `bblocks-config.yaml: profiles: [bblocks://ogc.bblocks.spec.profiles.specification]`. The postprocessor would then validate each block's `register.json` entry against it. This replaces the stub uplift step that asserts membership. |
| Q6 | **Graph-level checks in operation.** Rules over dependencies need the register graph and its imports. The postprocessor could validate entries against the merged `bblocks.ttl` of the register and its imports, rather than one entry at a time. |
| Q7 | **Layering rules.** Should a component (§5.2) be forbidden to depend on a specification (§5.1)? This is easy in SHACL once Q6 is solved. |
| Q8 | **Versions.** Should `version` map to RIM's concept plane (`rim:ConceptVersion` / `rim:version`) rather than `dct:hasVersion`? |

## 9. Next steps

1. Agree on Q1, Q2 and Q5. These change identifiers and behaviour, not only stubs.
2. Replace the stub schema with a `$ref` to (or a generated copy of) the authoritative
   `bblock.schema.yaml`, and add the register-level fields.
3. Run the base profile against a real `register.json` (the main OGC register) as a transform, and
   publish the result as ISO 19135 metadata.
4. Take the specification and component profiles to the relevant SWGs as draft entry criteria.
