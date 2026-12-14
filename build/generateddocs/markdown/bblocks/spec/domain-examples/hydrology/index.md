
# Example: Hydrology Domain Profile (Schema)

`ogc.bblocks.spec.domain-examples.hydrology` *v0.1*

An illustrative application domain profile: the entry requirements a hydrology community might set for its own register of building blocks, on top of the semantically annotated JSON Schema profile.

[*Status*](http://www.opengis.net/def/status): Experimental

## Description

## Example: Hydrology Domain Profile

**Status: illustrative example.** See the [design document](https://github.com/ogcincubator/bblocks-spec/blob/master/docs/design.md).

Application domains can set their own entry rules for the building blocks they adopt. To do so
they profile one of the generic profiles. This example is a hypothetical hydrology community
register. It profiles the
Semantically Annotated JSON Schema Profile (`ogc.bblocks.spec.profiles.semantic-json-schema`),
so every requirement of that profile (and of the base model) still applies, and it adds:

| Requirement | JSON (`register.json`) | RDF (SHACL) |
|---|---|---|
| build on the SOSA observation model, directly or transitively | `dependsOn` | `bblocks:dependsOn+` reaches `bblocks://ogc.sosa.properties.observation` |
| be tagged for discovery as `hydrology` | `tags` | `dcat:keyword` |
| be released (`experimental` or `stable`) | `status` | `bblocks:status` |

The pattern is the same at every level. A profile adds a class and a register item class, and
shapes that hold items to stricter requirements. It never relaxes its parent's requirements. A
block that enters the hydrology register therefore also satisfies the semantic schema profile and
the base building block model, and is still a valid ISO 19135 register item.

## Examples

### A streamflow observation schema entering the hydrology register
A hypothetical hydrology building block. It has a schema and a JSON-LD context. Through
its dependency on a gauged-observation block, it reaches both the SOSA observation
block (the domain requirement) and an ontology (the semantic profile's requirement).
The closure supplies what the registers say about those dependencies. The negative
test declares its own ontology and is tagged `hydrology`, so it meets the semantic
profile, but it does not build on SOSA, so the domain profile rejects it.

#### json
```json
{
  "itemIdentifier": "example.hydrology.streamflow-observation",
  "name": "Streamflow observation",
  "abstract": "An observation of discharge at a stream gauge, as a SOSA observation with hydrology-specific observed properties and units.",
  "status": "experimental",
  "dateTimeAddition": "2026-12-14T00:00:00Z",
  "dateOfLastChange": "2026-12-14",
  "itemClass": "schema",
  "version": "0.1",
  "dependsOn": [
    "bblocks://example.hydrology.gauged-observation"
  ],
  "ldContext": "https://example.org/hydrology-bblocks/build/annotated/hydrology/streamflow-observation/context.jsonld",
  "schema": {
    "application/json": "https://example.org/hydrology-bblocks/build/annotated/hydrology/streamflow-observation/schema.json"
  },
  "tags": [
    "hydrology",
    "streamflow",
    "observation"
  ]
}

```

#### jsonld
```jsonld
{
  "@context": [
    {
      "bblocks": "https://www.opengis.net/def/bblocks/",
      "bbsem": "https://www.opengis.net/def/bblocks/profile/semantic-json-schema/",
      "hydrobb": "https://example.org/def/hydrology-bblocks/",
      "rim": "https://w3id.org/ogc/rim/",
      "dct": "http://purl.org/dc/terms/",
      "prov": "http://www.w3.org/ns/prov#",
      "ex": "https://example.org/registers/"
    },
    "https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/domain-examples/hydrology/context.jsonld"
  ],
  "itemIdentifier": "example.hydrology.streamflow-observation",
  "name": "Streamflow observation",
  "abstract": "An observation of discharge at a stream gauge, as a SOSA observation with hydrology-specific observed properties and units.",
  "status": "experimental",
  "dateTimeAddition": "2026-12-14T00:00:00Z",
  "dateOfLastChange": "2026-12-14",
  "itemClass": "schema",
  "version": "0.1",
  "dependsOn": [
    "bblocks://example.hydrology.gauged-observation"
  ],
  "ldContext": "https://example.org/hydrology-bblocks/build/annotated/hydrology/streamflow-observation/context.jsonld",
  "schema": {
    "application/json": "https://example.org/hydrology-bblocks/build/annotated/hydrology/streamflow-observation/schema.json"
  },
  "tags": [
    "hydrology",
    "streamflow",
    "observation"
  ],
  "id": "bblocks://example.hydrology.streamflow-observation"
}
```

#### ttl
```ttl
@prefix bblocks: <https://www.opengis.net/def/bblocks/> .
@prefix bbsem: <https://www.opengis.net/def/bblocks/profile/semantic-json-schema/> .
@prefix dcat: <http://www.w3.org/ns/dcat#> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix hydrobb: <https://example.org/def/hydrology-bblocks/> .
@prefix rim: <https://w3id.org/ogc/rim/> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<bblocks://example.hydrology.streamflow-observation> a hydrobb:HydrologyBBlock,
        rim:RegisterItem,
        bblocks:BBlock,
        bbsem:SemanticSchemaBBlock ;
    dct:abstract "An observation of discharge at a stream gauge, as a SOSA observation with hydrology-specific observed properties and units." ;
    dct:created "2026-12-14T00:00:00+00:00"^^xsd:dateTime ;
    dct:hasVersion "0.1" ;
    dct:modified "2026-12-14"^^xsd:date ;
    dct:title "Streamflow observation" ;
    dcat:keyword "hydrology",
        "observation",
        "streamflow" ;
    rim:functionalIdentifier "example.hydrology.streamflow-observation"^^xsd:anyURI ;
    rim:itemClass hydrobb:hydrologyItemClass ;
    rim:objectIdentifier "bblocks://example.hydrology.streamflow-observation"^^xsd:anyURI ;
    rim:publicationStatus rim:published ;
    rim:validityStatus rim:valid ;
    bblocks:dependsOn <bblocks://example.hydrology.gauged-observation> ;
    bblocks:hasJsonLdContext <https://example.org/hydrology-bblocks/build/annotated/hydrology/streamflow-observation/context.jsonld> ;
    bblocks:hasSchema <https://example.org/hydrology-bblocks/build/annotated/hydrology/streamflow-observation/schema.json> ;
    bblocks:itemClass <https://www.opengis.net/def/bblocks/item-class/schema> ;
    bblocks:status <http://www.opengis.net/def/status/experimental> .


```


### The domain register and its governance
The domain register is governed by the domain community, not by OGC. Its register item
class comes from this profile. Its entries can still be read, alongside every other
Building Blocks register, as ISO 19135 register items.

#### turtle
```turtle
ex:hydrology-bblocks a rim:Register ;
    dct:title "Hydrology building blocks (example)" ;
    rim:registerOwner ex:hydrology-community ;
    rim:controlBody ex:hydrology-dwg .

hydrobb:hydrologyItemClass rim:definedIn ex:hydrology-bblocks .

ex:hydrology-community a prov:Organization ;
    dct:title "An example hydrology community" .
ex:hydrology-dwg a prov:Agent ;
    dct:title "Hydrology Domain Working Group (example)" .

```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Hydrology building block register entry (example domain profile)
description: STUB. Example entry requirements set by an application domain.
allOf:
- $ref: https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/semantic-json-schema/schema.yaml
- type: object
  required:
  - dependsOn
  - tags
  properties:
    status:
      enum:
      - experimental
      - stable
    tags:
      type: array
      contains:
        const: hydrology
x-bblocks-metadata:
  itemIdentifier: ogc.bblocks.spec.domain-examples.hydrology
  register: https://ogcincubator.github.io/bblocks-spec/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-14'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/domain-examples/hydrology/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/domain-examples/hydrology/schema.yaml)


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
[context.jsonld](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/domain-examples/hydrology/context.jsonld)

## Sources

* [W3C/OGC Semantic Sensor Network Ontology (SOSA/SSN)](https://www.w3.org/TR/vocab-ssn/)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-spec](https://github.com/ogcincubator/bblocks-spec)
* Path: `_sources/domain-examples/hydrology`

