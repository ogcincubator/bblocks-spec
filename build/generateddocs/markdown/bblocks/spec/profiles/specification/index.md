
# OGC Specification Building Block Profile (Schema)

`ogc.bblocks.spec.profiles.specification` *v0.1*

Entry requirements for a register of building blocks that define OGC specifications (Standards and their parts): ModSpec requirements and conformance classes, a published source document, a version, and the building blocks the specification is assembled from.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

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

## Examples

### A specification entering the register of OGC specifications
An illustrative entry for OGC API - Features - Part 1 as a specification building
block. It declares its ModSpec requirements and conformance classes, cites the
published document, and lists the building blocks it is assembled from. Entering
the register makes it a `bbspec:SpecificationBBlock` with register item class
`bbspec:specificationItemClass`.

#### json
```json
{
  "itemIdentifier": "ogc.api.features.part1-core",
  "name": "OGC API - Features - Part 1: Core",
  "abstract": "Building blocks to create, modify and query features on the Web.",
  "status": "stable",
  "dateTimeAddition": "2023-05-19T00:00:00Z",
  "dateOfLastChange": "2023-05-19",
  "itemClass": "api",
  "version": "1.0.1",
  "requirementClasses": [
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/req/core",
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/req/geojson"
  ],
  "conformanceClasses": [
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/core",
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/geojson"
  ],
  "dependsOn": [
    "bblocks://ogc.api.common.landingPage",
    "bblocks://ogc.api.common.confClasses",
    "bblocks://ogc.geo.common.parameters.bbox",
    "bblocks://ogc.geo.features.featureCollection"
  ],
  "sources": [
    {
      "title": "OGC 17-069r4, OGC API - Features - Part 1: Core corrigendum",
      "link": "https://docs.ogc.org/is/17-069r4/17-069r4.html"
    }
  ],
  "tags": [
    "OGC API",
    "features"
  ]
}

```

#### jsonld
```jsonld
{
  "@context": [
    {
      "bblocks": "https://www.opengis.net/def/bblocks/",
      "bbspec": "https://www.opengis.net/def/bblocks/profile/specification/",
      "rim": "https://w3id.org/ogc/rim/",
      "dct": "http://purl.org/dc/terms/",
      "prov": "http://www.w3.org/ns/prov#",
      "ex": "https://example.org/registers/"
    },
    "https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/specification/context.jsonld"
  ],
  "itemIdentifier": "ogc.api.features.part1-core",
  "name": "OGC API - Features - Part 1: Core",
  "abstract": "Building blocks to create, modify and query features on the Web.",
  "status": "stable",
  "dateTimeAddition": "2023-05-19T00:00:00Z",
  "dateOfLastChange": "2023-05-19",
  "itemClass": "api",
  "version": "1.0.1",
  "requirementClasses": [
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/req/core",
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/req/geojson"
  ],
  "conformanceClasses": [
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/core",
    "http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/geojson"
  ],
  "dependsOn": [
    "bblocks://ogc.api.common.landingPage",
    "bblocks://ogc.api.common.confClasses",
    "bblocks://ogc.geo.common.parameters.bbox",
    "bblocks://ogc.geo.features.featureCollection"
  ],
  "sources": [
    {
      "title": "OGC 17-069r4, OGC API - Features - Part 1: Core corrigendum",
      "link": "https://docs.ogc.org/is/17-069r4/17-069r4.html"
    }
  ],
  "tags": [
    "OGC API",
    "features"
  ],
  "id": "bblocks://ogc.api.features.part1-core"
}
```

#### ttl
```ttl
@prefix bblocks: <https://www.opengis.net/def/bblocks/> .
@prefix bbspec: <https://www.opengis.net/def/bblocks/profile/specification/> .
@prefix dcat: <http://www.w3.org/ns/dcat#> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix rim: <https://w3id.org/ogc/rim/> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<bblocks://ogc.api.features.part1-core> a rim:RegisterItem,
        bblocks:BBlock,
        bbspec:SpecificationBBlock ;
    dct:abstract "Building blocks to create, modify and query features on the Web." ;
    dct:created "2023-05-19T00:00:00+00:00"^^xsd:dateTime ;
    dct:hasVersion "1.0.1" ;
    dct:modified "2023-05-19"^^xsd:date ;
    dct:source <https://docs.ogc.org/is/17-069r4/17-069r4.html> ;
    dct:title "OGC API - Features - Part 1: Core" ;
    dcat:keyword "OGC API",
        "features" ;
    rim:functionalIdentifier "ogc.api.features.part1-core"^^xsd:anyURI ;
    rim:itemClass bbspec:specificationItemClass ;
    rim:objectIdentifier "bblocks://ogc.api.features.part1-core"^^xsd:anyURI ;
    rim:publicationStatus rim:published ;
    rim:validityStatus rim:valid ;
    bblocks:conformanceClass <http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/core>,
        <http://www.opengis.net/spec/ogcapi-features-1/1.0/conf/geojson> ;
    bblocks:dependsOn <bblocks://ogc.api.common.confClasses>,
        <bblocks://ogc.api.common.landingPage>,
        <bblocks://ogc.geo.common.parameters.bbox>,
        <bblocks://ogc.geo.features.featureCollection> ;
    bblocks:itemClass <https://www.opengis.net/def/bblocks/item-class/api> ;
    bblocks:requirementClass <http://www.opengis.net/spec/ogcapi-features-1/1.0/req/core>,
        <http://www.opengis.net/spec/ogcapi-features-1/1.0/req/geojson> ;
    bblocks:status <http://www.opengis.net/def/status/stable> .

<https://docs.ogc.org/is/17-069r4/17-069r4.html> rdfs:label "OGC 17-069r4, OGC API - Features - Part 1: Core corrigendum" .


```


### The register of OGC specifications
The register-level governance that the profile assumes: the register points to the
profile's register specification, and the OGC Technical Committee is its control body.
Proposers are Standards Working Groups.

#### turtle
```turtle
ex:ogc-specifications a rim:Register ;
    dct:title "Register of OGC specification building blocks" ;
    rim:hasSpecification bbspec:registerSpecification ;
    rim:registerOwner ex:ogc ;
    rim:controlBody ex:ogc-tc ;
    rim:proposer ex:features-swg .

bbspec:registerSpecification a rim:RegisterSpecification ;
    dct:title "Register of OGC specification building blocks — register specification (STUB)" .

bbspec:specificationItemClass rim:definedIn ex:ogc-specifications .

ex:ogc a prov:Organization .
ex:ogc-tc a prov:Agent ; dct:title "OGC Technical Committee" .
ex:features-swg a prov:Agent ; dct:title "OGC API - Features Standards Working Group" .

```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Specification building block register entry
description: STUB. Entry requirements for a register of OGC specifications.
allOf:
- $ref: https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/bblock-model/schema.yaml
- type: object
  required:
  - version
  - requirementClasses
  - conformanceClasses
  - sources
  - dependsOn
  properties:
    status:
      enum:
      - under-development
      - experimental
      - stable
      - superseded
      - retired
    requirementClasses:
      type: array
      minItems: 1
      items:
        type: string
        pattern: ^http://www\.opengis\.net/spec/
    conformanceClasses:
      type: array
      minItems: 1
      items:
        type: string
        pattern: ^http://www\.opengis\.net/spec/
    sources:
      type: array
      minItems: 1
    dependsOn:
      type: array
      minItems: 1
x-bblocks-metadata:
  itemIdentifier: ogc.bblocks.spec.profiles.specification
  register: https://ogcincubator.github.io/bblocks-spec/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-14'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/specification/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/specification/schema.yaml)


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
[context.jsonld](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/specification/context.jsonld)

## Sources

* [OGC Modular Specification (ModSpec)](https://docs.ogc.org/is/08-131r3/08-131r3.html)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-spec](https://github.com/ogcincubator/bblocks-spec)
* Path: `_sources/profiles/specification`

