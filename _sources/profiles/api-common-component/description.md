## OGC API Common Component Profile

**Status: design stub.** See the [design document](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md).

This profile treats OGC API Common as a **register of reusable components**. Other OGC API
Standards build their APIs from paths, parameters, headers, responses and schemas held in it.
The profile of the Building Block Information Model (`ogc.bblocks.spec.bblock-model`)
sets what a component must provide to enter that register:

| Requirement | JSON (`register.json`) | RDF (SHACL) |
|---|---|---|
| be an OpenAPI-level component (`path`, `parameter`, `header`, `cookie`, `response`, `schema`, `datatype` or `api`) | `itemClass` | `bblocks:itemClass` |
| be released for reuse: `experimental` or `stable` (or retained for history as `superseded`/`retired`) | `status` | `bblocks:status` |
| trace to at least one conformance class of an OGC API Standard (`http://www.opengis.net/spec/ogcapi-...`) | `conformanceClasses` | `bblocks:conformanceClass` |
| publish a (JSON) schema | `schema` | `bblocks:hasSchema` |

These are the entry rules of a register of lower-level building blocks. Compare them with the
specification profile (`ogc.bblocks.spec.profiles.specification`): a specification is
assembled from components like these, and is what a Standards Working Group governs.

Items entering this register are `bbapi:ApiComponentBBlock` with register item class
`bbapi:apiComponentItemClass`.
