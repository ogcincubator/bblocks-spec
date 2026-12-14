## OGC Specification Building Block Profile

**Status: design stub.** See the [design document](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md).

A profile of the Building Block Information Model (`ogc.bblocks.spec.bblock-model`) that
sets what a building block must provide to enter a **register of OGC specifications**. A
specification building block stands for a Standard or a part of a Standard. It is the unit that
an OGC Standards Working Group governs, assembled from lower-level building blocks.

To enter the register, a building block must:

| Requirement | JSON (`register.json`) | RDF (SHACL) |
|---|---|---|
| declare at least one ModSpec requirements class under `http://www.opengis.net/spec/` | `requirementClasses` | `bblocks:requirementClass` |
| declare at least one ModSpec conformance class under `http://www.opengis.net/spec/` | `conformanceClasses` | `bblocks:conformanceClass` |
| cite the source document of the specification | `sources` | `dct:source` |
| carry a version | `version` | `dct:hasVersion` |
| list the building blocks it is assembled from | `dependsOn` | `bblocks:dependsOn` |
| have a lifecycle status (not `reserved`, `submitted` or `invalid`) | `status` | `bblocks:status` |

Items entering this register are `bbspec:SpecificationBBlock` with register item class
`bbspec:specificationItemClass`. The register's own governance (owner, control body) is recorded on
the `rim:Register`; see the second example.
