## Semantically Annotated JSON Schema Profile

**Status: design stub.** See the [design document](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md).

A JSON Schema says what valid data looks like. It does not say what the data *means*. This profile
of the Building Block Information Model (`ogc.bblocks.spec.bblock-model`) admits only
schema building blocks whose meaning is defined:

| Requirement | JSON (`register.json`) | RDF (SHACL) |
|---|---|---|
| be a JSON Schema block (`schema` or `datatype`) | `itemClass` | `bblocks:itemClass` |
| publish a schema | `schema` | `bblocks:hasSchema` |
| publish a JSON-LD context | `ldContext` | `bblocks:hasJsonLdContext` |
| declare an ontology, **or** depend (directly or transitively) on a block that declares one | `ontology` or `dependsOn` | `bblocks:hasOntology` or `bblocks:dependsOn+/bblocks:hasOntology` |

The JSON Schema can only check that `ontology` or `dependsOn` is present. Whether some dependency
actually declares an ontology is a graph question. SHACL answers it, given the descriptions of
the dependencies. In a register these come from `register.json` and its imports; in these examples
they come from a SHACL closure.

Application domains are expected to profile this block further: see the
hydrology example (`ogc.bblocks.spec.domain-examples.hydrology`).
