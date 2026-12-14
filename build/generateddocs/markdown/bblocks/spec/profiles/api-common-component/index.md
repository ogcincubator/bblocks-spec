
# OGC API Common Component Profile (Schema)

`ogc.bblocks.spec.profiles.api-common-component` *v0.1*

Entry requirements for a register of reusable OGC API components (paths, parameters, headers, responses, schemas) that OGC API Common could maintain for other OGC API Standards to reuse.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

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

## Examples

### A reusable parameter entering the OGC API Common component register
The `bbox` parameter from the main OGC Building Blocks register (fields abridged,
conformance class added). It is stable, traces to an OGC API conformance class and
publishes a schema, so it can enter the component register as a
`bbapi:ApiComponentBBlock`. The negative test shows the landing page block, which
is still `under-development` and so cannot enter yet.

#### json
```json
{
  "itemIdentifier": "ogc.geo.common.parameters.bbox",
  "name": "bbox",
  "abstract": "The bbox query parameter: only items whose geometry intersects the bounding box are returned.",
  "status": "stable",
  "dateTimeAddition": "2023-05-19T00:00:00Z",
  "dateOfLastChange": "2023-05-19",
  "itemClass": "parameter",
  "version": "1.0",
  "conformanceClasses": [
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/core"
  ],
  "schema": {
    "application/yaml": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/common/parameters/bbox/schema.yaml",
    "application/json": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/common/parameters/bbox/schema.json"
  },
  "dependsOn": [
    "bblocks://ogc.geo.common.data_types.bounding_box"
  ]
}

```

#### jsonld
```jsonld
{
  "@context": [
    {
      "bblocks": "https://www.opengis.net/def/bblocks/",
      "bbapi": "https://www.opengis.net/def/bblocks/profile/api-common-component/",
      "rim": "https://w3id.org/ogc/rim/"
    },
    "https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/api-common-component/context.jsonld"
  ],
  "itemIdentifier": "ogc.geo.common.parameters.bbox",
  "name": "bbox",
  "abstract": "The bbox query parameter: only items whose geometry intersects the bounding box are returned.",
  "status": "stable",
  "dateTimeAddition": "2023-05-19T00:00:00Z",
  "dateOfLastChange": "2023-05-19",
  "itemClass": "parameter",
  "version": "1.0",
  "conformanceClasses": [
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/core"
  ],
  "schema": {
    "application/yaml": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/common/parameters/bbox/schema.yaml",
    "application/json": "https://opengeospatial.github.io/bblocks/annotated-schemas/geo/common/parameters/bbox/schema.json"
  },
  "dependsOn": [
    "bblocks://ogc.geo.common.data_types.bounding_box"
  ],
  "id": "bblocks://ogc.geo.common.parameters.bbox"
}
```

#### ttl
```ttl
@prefix bbapi: <https://www.opengis.net/def/bblocks/profile/api-common-component/> .
@prefix bblocks: <https://www.opengis.net/def/bblocks/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix rim: <https://w3id.org/ogc/rim/> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<bblocks://ogc.geo.common.parameters.bbox> a rim:RegisterItem,
        bblocks:BBlock,
        bbapi:ApiComponentBBlock ;
    dct:abstract "The bbox query parameter: only items whose geometry intersects the bounding box are returned." ;
    dct:created "2023-05-19T00:00:00+00:00"^^xsd:dateTime ;
    dct:hasVersion "1.0" ;
    dct:modified "2023-05-19"^^xsd:date ;
    dct:title "bbox" ;
    rim:functionalIdentifier "ogc.geo.common.parameters.bbox"^^xsd:anyURI ;
    rim:itemClass bbapi:apiComponentItemClass ;
    rim:objectIdentifier "bblocks://ogc.geo.common.parameters.bbox"^^xsd:anyURI ;
    rim:publicationStatus rim:published ;
    rim:validityStatus rim:valid ;
    bblocks:conformanceClass <http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/core> ;
    bblocks:dependsOn <bblocks://ogc.geo.common.data_types.bounding_box> ;
    bblocks:hasSchema <https://opengeospatial.github.io/bblocks/annotated-schemas/geo/common/parameters/bbox/schema.json>,
        <https://opengeospatial.github.io/bblocks/annotated-schemas/geo/common/parameters/bbox/schema.yaml> ;
    bblocks:itemClass <https://www.opengis.net/def/bblocks/item-class/parameter> ;
    bblocks:status <http://www.opengis.net/def/status/stable> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: OGC API Common component register entry
description: STUB. Entry requirements for a register of reusable OGC API components.
allOf:
- $ref: https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/bblock-model/schema.yaml
- type: object
  required:
  - conformanceClasses
  - schema
  properties:
    itemClass:
      enum:
      - path
      - parameter
      - header
      - cookie
      - response
      - schema
      - datatype
      - api
    status:
      enum:
      - experimental
      - stable
      - superseded
      - retired
    conformanceClasses:
      type: array
      minItems: 1
      contains:
        type: string
        pattern: ^http://www\.opengis\.net/spec/ogcapi-
x-bblocks-metadata:
  itemIdentifier: ogc.bblocks.spec.profiles.api-common-component
  register: https://ogcincubator.github.io/bblocks-spec/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-14'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/api-common-component/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/api-common-component/schema.yaml)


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
[context.jsonld](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/api-common-component/context.jsonld)

## Sources

* [OGC API - Common](https://ogcapi.ogc.org/common/)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-spec](https://github.com/ogcincubator/bblocks-spec)
* Path: `_sources/profiles/api-common-component`

