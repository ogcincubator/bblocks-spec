
# Building Block Information Model (Schema)

`ogc.bblocks.spec.bblock-model` *v0.1*

The information model of an OGC Building Block, expressed as a profile of the Registered Item Model (ISO 19135:2026): every building block is a governed register item, and register.json metadata maps onto register item metadata through a JSON-LD context.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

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

## Examples

### A register.json entry read as a register item
An entry from the main OGC Building Blocks register, unchanged. The JSON-LD context
and semantic uplift turn it into a `rim:RegisterItem`. It gets the object identifier
`bblocks://ogc.geo.features.feature`, the default register item class
`bblocks:buildingBlockItemClass`, and the validity and publication status that
correspond to `"status": "stable"`.

#### json
```json
{
  "itemIdentifier": "ogc.geo.features.feature",
  "name": "Feature",
  "abstract": "A feature. Any spatial object that may or may not have a geometry.",
  "status": "stable",
  "dateTimeAddition": "2023-05-19T00:00:00Z",
  "dateOfLastChange": "2023-05-19",
  "itemClass": "schema",
  "register": "ogc-building-block-register",
  "version": "1.0",
  "dependsOn": [
    "bblocks://ogc.geo.common.data_types.geojson"
  ],
  "schema": {
    "application/yaml": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/schema.yaml",
    "application/json": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/schema.json"
  },
  "ldContext": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/context.jsonld",
  "tags": [
    "feature",
    "geojson"
  ]
}

```

#### jsonld
```jsonld
{
  "@context": [
    {
      "bblocks": "https://www.opengis.net/def/bblocks/",
      "rim": "https://w3id.org/ogc/rim/",
      "dct": "http://purl.org/dc/terms/"
    },
    "https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/bblock-model/context.jsonld"
  ],
  "itemIdentifier": "ogc.geo.features.feature",
  "name": "Feature",
  "abstract": "A feature. Any spatial object that may or may not have a geometry.",
  "status": "stable",
  "dateTimeAddition": "2023-05-19T00:00:00Z",
  "dateOfLastChange": "2023-05-19",
  "itemClass": "schema",
  "register": "ogc-building-block-register",
  "version": "1.0",
  "dependsOn": [
    "bblocks://ogc.geo.common.data_types.geojson"
  ],
  "schema": {
    "application/yaml": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/schema.yaml",
    "application/json": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/schema.json"
  },
  "ldContext": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/context.jsonld",
  "tags": [
    "feature",
    "geojson"
  ],
  "id": "bblocks://ogc.geo.features.feature"
}
```

#### ttl
```ttl
@prefix bblocks: <https://www.opengis.net/def/bblocks/> .
@prefix dcat: <http://www.w3.org/ns/dcat#> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix rim: <https://w3id.org/ogc/rim/> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<bblocks://ogc.geo.features.feature> a rim:RegisterItem,
        bblocks:BBlock ;
    dct:abstract "A feature. Any spatial object that may or may not have a geometry." ;
    dct:created "2023-05-19T00:00:00+00:00"^^xsd:dateTime ;
    dct:hasVersion "1.0" ;
    dct:modified "2023-05-19"^^xsd:date ;
    dct:title "Feature" ;
    dcat:keyword "feature",
        "geojson" ;
    rim:functionalIdentifier "ogc.geo.features.feature"^^xsd:anyURI ;
    rim:itemClass bblocks:buildingBlockItemClass ;
    rim:objectIdentifier "bblocks://ogc.geo.features.feature"^^xsd:anyURI ;
    rim:publicationStatus rim:published ;
    rim:validityStatus rim:valid ;
    bblocks:dependsOn <bblocks://ogc.geo.common.data_types.geojson> ;
    bblocks:hasJsonLdContext <https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/context.jsonld> ;
    bblocks:hasSchema <https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/schema.json>,
        <https://opengeospatial.github.io/bblocks/annotated-schemas/geo/features/feature/schema.yaml> ;
    bblocks:itemClass <https://www.opengis.net/def/bblocks/item-class/schema> ;
    bblocks:status <http://www.opengis.net/def/status/stable> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Building block register entry
description: 'STUB. One building block entry, as published in a register.json (the
  fields of bblock.json plus

  the fields the postprocessor adds). Only the fields relevant to the register item
  model are

  constrained here; the authoritative metadata schema is bblock.schema.yaml in bblocks-postprocess.

  '
type: object
required:
- itemIdentifier
- name
- status
- itemClass
properties:
  id:
    description: 'IRI of the building block. Normally absent from register.json; uplift
      sets it to

      bblocks://{itemIdentifier}.

      '
    type: string
    format: uri
    x-jsonld-id: '@id'
  itemIdentifier:
    description: Globally unique, dot-separated identifier (register identifier-prefix
      + path).
    type: string
    pattern: ^[A-Za-z0-9_-]+(\.[A-Za-z0-9_-]+)+$
    x-jsonld-id: https://w3id.org/ogc/rim/functionalIdentifier
    x-jsonld-type: http://www.w3.org/2001/XMLSchema#anyURI
  name:
    type: string
    x-jsonld-id: http://purl.org/dc/terms/title
  abstract:
    type: string
    x-jsonld-id: http://purl.org/dc/terms/abstract
  description:
    type: string
    x-jsonld-id: http://purl.org/dc/terms/description
  status:
    enum:
    - retired
    - superseded
    - experimental
    - stable
    - under-development
    - invalid
    - reserved
    - submitted
    x-jsonld-id: https://www.opengis.net/def/bblocks/status
    x-jsonld-type: '@id'
    x-jsonld-base: http://www.opengis.net/def/status/
  itemClass:
    description: Technical kind of building block (not the RIM register item class).
    enum:
    - schema
    - datatype
    - path
    - parameter
    - header
    - cookie
    - response
    - api
    - model
    - requirements-class
    - clause
    - terms
    - references
    x-jsonld-id: https://www.opengis.net/def/bblocks/itemClass
    x-jsonld-type: '@id'
    x-jsonld-base: https://www.opengis.net/def/bblocks/item-class/
  version:
    type: string
    x-jsonld-id: http://purl.org/dc/terms/hasVersion
  dateTimeAddition:
    type: string
    format: date-time
    x-jsonld-id: http://purl.org/dc/terms/created
    x-jsonld-type: http://www.w3.org/2001/XMLSchema#dateTime
  dateOfLastChange:
    type: string
    format: date
    x-jsonld-id: http://purl.org/dc/terms/modified
    x-jsonld-type: http://www.w3.org/2001/XMLSchema#date
  register:
    type: string
  predecessor:
    type: string
    x-jsonld-id: https://w3id.org/ogc/rim/supersedes
    x-jsonld-type: '@vocab'
    x-jsonld-vocab: https://www.opengis.net/def/bblocks///
  successor:
    type: string
    x-jsonld-id: https://w3id.org/ogc/rim/supersededBy
    x-jsonld-type: '@vocab'
    x-jsonld-vocab: https://www.opengis.net/def/bblocks///
  dependsOn:
    $ref: '#/$defs/bblockRefs'
    x-jsonld-id: https://www.opengis.net/def/bblocks/dependsOn
    x-jsonld-type: '@vocab'
    x-jsonld-vocab: https://www.opengis.net/def/bblocks///
  isProfileOf:
    $ref: '#/$defs/bblockRefs'
    x-jsonld-id: http://www.w3.org/ns/dx/prof/isProfileOf
    x-jsonld-type: '@vocab'
    x-jsonld-vocab: https://www.opengis.net/def/bblocks///
  seeAlso:
    type: array
    items:
      type: string
    x-jsonld-id: http://www.w3.org/2000/01/rdf-schema#seeAlso
    x-jsonld-type: '@id'
  schema:
    description: Annotated schema URLs, keyed by media type.
    type: object
    additionalProperties:
      type: string
      format: uri
    x-jsonld-id: https://www.opengis.net/def/bblocks/hasSchema
    x-jsonld-type: '@id'
    x-jsonld-container: '@index'
  ldContext:
    type: string
    format: uri
    x-jsonld-id: https://www.opengis.net/def/bblocks/hasJsonLdContext
    x-jsonld-type: '@id'
  ontology:
    type: string
    format: uri
    x-jsonld-id: https://www.opengis.net/def/bblocks/hasOntology
    x-jsonld-type: '@id'
  requirementClasses:
    type: array
    items:
      type: string
      format: uri
    x-jsonld-id: https://www.opengis.net/def/bblocks/requirementClass
    x-jsonld-type: '@id'
  conformanceClasses:
    type: array
    items:
      type: string
      pattern: ^https?://.*
    x-jsonld-id: https://www.opengis.net/def/bblocks/conformanceClass
    x-jsonld-type: '@id'
  sources:
    type: array
    items:
      type: object
      required:
      - title
      properties:
        title:
          type: string
          x-jsonld-id: http://www.w3.org/2000/01/rdf-schema#label
        link:
          type: string
          format: uri
          x-jsonld-id: '@id'
    x-jsonld-id: http://purl.org/dc/terms/source
  tags:
    type: array
    items:
      type: string
    x-jsonld-id: http://www.w3.org/ns/dcat#keyword
$defs:
  bblockRefs:
    description: bblocks:// URIs (as published in register.json) or bare identifiers.
    oneOf:
    - type: string
    - type: array
      items:
        type: string
x-jsonld-prefixes:
  rim: https://w3id.org/ogc/rim/
  xsd: http://www.w3.org/2001/XMLSchema#
  dct: http://purl.org/dc/terms/
  bblocks: https://www.opengis.net/def/bblocks/
  prof: http://www.w3.org/ns/dx/prof/
  rdfs: http://www.w3.org/2000/01/rdf-schema#
  dcat: http://www.w3.org/ns/dcat#
x-bblocks-metadata:
  itemIdentifier: ogc.bblocks.spec.bblock-model
  register: https://ogcincubator.github.io/bblocks-spec/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-14'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/bblock-model/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/bblock-model/schema.yaml)


# JSON-LD Context

```jsonld
{
  "@context": {
    "id": "@id",
    "itemIdentifier": {
      "@id": "rim:functionalIdentifier",
      "@type": "xsd:anyURI"
    },
    "name": "dct:title",
    "abstract": "dct:abstract",
    "description": "dct:description",
    "status": {
      "@context": {
        "@base": "http://www.opengis.net/def/status/"
      },
      "@id": "bblocks:status",
      "@type": "@id"
    },
    "itemClass": {
      "@context": {
        "@base": "https://www.opengis.net/def/bblocks/item-class/"
      },
      "@id": "bblocks:itemClass",
      "@type": "@id"
    },
    "version": "dct:hasVersion",
    "dateTimeAddition": {
      "@id": "dct:created",
      "@type": "xsd:dateTime"
    },
    "dateOfLastChange": {
      "@id": "dct:modified",
      "@type": "xsd:date"
    },
    "predecessor": {
      "@context": {
        "@vocab": "https://www.opengis.net/def/bblocks///"
      },
      "@id": "rim:supersedes",
      "@type": "@vocab"
    },
    "successor": {
      "@context": {
        "@vocab": "https://www.opengis.net/def/bblocks///"
      },
      "@id": "rim:supersededBy",
      "@type": "@vocab"
    },
    "dependsOn": {
      "@context": {
        "@vocab": "https://www.opengis.net/def/bblocks///"
      },
      "@id": "bblocks:dependsOn",
      "@type": "@vocab"
    },
    "isProfileOf": {
      "@context": {
        "@vocab": "https://www.opengis.net/def/bblocks///"
      },
      "@id": "prof:isProfileOf",
      "@type": "@vocab"
    },
    "seeAlso": {
      "@id": "rdfs:seeAlso",
      "@type": "@id"
    },
    "schema": {
      "@id": "bblocks:hasSchema",
      "@type": "@id",
      "@container": "@index"
    },
    "ldContext": {
      "@id": "bblocks:hasJsonLdContext",
      "@type": "@id"
    },
    "ontology": {
      "@id": "bblocks:hasOntology",
      "@type": "@id"
    },
    "requirementClasses": {
      "@id": "bblocks:requirementClass",
      "@type": "@id"
    },
    "conformanceClasses": {
      "@id": "bblocks:conformanceClass",
      "@type": "@id"
    },
    "sources": {
      "@context": {
        "title": "rdfs:label",
        "link": "@id"
      },
      "@id": "dct:source"
    },
    "tags": "dcat:keyword",
    "rim": "https://w3id.org/ogc/rim/",
    "xsd": "http://www.w3.org/2001/XMLSchema#",
    "dct": "http://purl.org/dc/terms/",
    "bblocks": "https://www.opengis.net/def/bblocks/",
    "prof": "http://www.w3.org/ns/dx/prof/",
    "rdfs": "http://www.w3.org/2000/01/rdf-schema#",
    "dcat": "http://www.w3.org/ns/dcat#",
    "@version": 1.1
  }
}
```

You can find the full JSON-LD context here:
[context.jsonld](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/bblock-model/context.jsonld)

## Sources

* [Building Blocks information model as a profile of the Registered Item Model (design document)](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md)
* [bblock.json metadata schema](https://github.com/opengeospatial/bblocks-postprocess/blob/master/ogc/bblocks/schemas/bblock.schema.yaml)
* [ISO 19135:2026, Geographic information — Registration and register governance](https://www.iso.org/standard/86261.html)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-spec](https://github.com/ogcincubator/bblocks-spec)
* Path: `_sources/bblock-model`

