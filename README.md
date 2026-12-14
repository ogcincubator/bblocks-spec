# OGC Building Blocks Specification

The information model of [OGC Building Blocks](https://ogcincubator.github.io/bblocks-docs/),
expressed as a profile of the [Registered Item Model](https://github.com/ogcincubator/registered-item-model)
(ISO 19135:2026). Profiles of it set the entry requirements for particular registers of building blocks.

**Status: design and stubs, for discussion.** Start with the [design document](docs/design.md).

## Contents

| Block | Identifier | What it is |
|---|---|---|
| [`bblock-model`](_sources/bblock-model) | `ogc.bblocks.spec.bblock-model` | Base: a building block is a `rim:RegisterItem`. Maps `register.json` entries onto RIM |
| [`profiles/specification`](_sources/profiles/specification) | `ogc.bblocks.spec.profiles.specification` | Entry requirements for a register of **OGC specifications** |
| [`profiles/api-common-component`](_sources/profiles/api-common-component) | `ogc.bblocks.spec.profiles.api-common-component` | Entry requirements for **OGC API Common** as a register of reusable components |
| [`profiles/semantic-json-schema`](_sources/profiles/semantic-json-schema) | `ogc.bblocks.spec.profiles.semantic-json-schema` | **Semantically annotated JSON Schema** blocks: JSON-LD context + ontology (own or via dependency) |
| [`domain-examples/hydrology`](_sources/domain-examples/hydrology) | `ogc.bblocks.spec.domain-examples.hydrology` | Example **application domain** profile |

Each block has a passing example and at least one negative test (`tests/*-fail.json`).

## Building and publishing

This register publishes to the **`gh-pages` branch** (`deploy.mode: branch` in
[`bblocks-config.yaml`](bblocks-config.yaml)). `build/` is not committed to `master`. After the first
workflow run on `master` has created the branch, set *Settings → Pages → Source* to
"Deploy from a branch", `gh-pages`, `/ (root)`.

To build locally (requires Docker):

```bash
./build.sh --skip-permissions true   # process and validate into build-local/
./view.sh                            # preview at http://localhost:9090/
```

See [USAGE.md](USAGE.md) for general building block template usage.
