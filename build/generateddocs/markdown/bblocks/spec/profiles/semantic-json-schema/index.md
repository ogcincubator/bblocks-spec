
# Semantically Annotated JSON Schema Profile (Schema)

`ogc.bblocks.spec.profiles.semantic-json-schema` *v0.1*

Entry requirements for JSON Schema building blocks whose data has defined meaning: a JSON-LD context, and either an ontology declared by the block or a dependency (direct or transitive) on a block that declares one.

[*Status*](http://www.opengis.net/def/status): Under development

## Description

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

## Examples

### A schema whose meaning comes from an ontology it depends on
The Register Item schema from the Registered Item Model register. It publishes a
schema and a JSON-LD context but declares no ontology of its own. It depends on the
Register schema, which depends on the RIM core ontology block, which declares the
ontology. The SHACL closure supplies those two facts about the dependencies, as a
register would. The negative test is a schema that has a context but no ontology
anywhere in its dependencies. It passes JSON Schema validation and fails SHACL.

#### json
```json
{
  "itemIdentifier": "ogc.rim.schemas.register-item",
  "name": "Register Item",
  "abstract": "A REGISTER ITEM model with JSON/LD/RDF implementation as defined by ISO/FDIS 19135:2026.",
  "status": "under-development",
  "dateTimeAddition": "2026-09-25T00:00:00Z",
  "dateOfLastChange": "2026-11-25",
  "itemClass": "schema",
  "version": "0.2",
  "dependsOn": [
    "bblocks://ogc.rim.schemas.concept-version",
    "bblocks://ogc.rim.schemas.register",
    "bblocks://ogc.rim.schemas.register-item-class"
  ],
  "ldContext": "https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/context.jsonld",
  "schema": {
    "application/yaml": "https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/schema.yaml",
    "application/json": "https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/schema.json"
  }
}

```

#### jsonld
```jsonld
{
  "@context": [
    {
      "bblocks": "https://www.opengis.net/def/bblocks/",
      "bbsem": "https://www.opengis.net/def/bblocks/profile/semantic-json-schema/",
      "rim": "https://w3id.org/ogc/rim/"
    },
    "https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/semantic-json-schema/context.jsonld"
  ],
  "itemIdentifier": "ogc.rim.schemas.register-item",
  "name": "Register Item",
  "abstract": "A REGISTER ITEM model with JSON/LD/RDF implementation as defined by ISO/FDIS 19135:2026.",
  "status": "under-development",
  "dateTimeAddition": "2026-09-25T00:00:00Z",
  "dateOfLastChange": "2026-11-25",
  "itemClass": "schema",
  "version": "0.2",
  "dependsOn": [
    "bblocks://ogc.rim.schemas.concept-version",
    "bblocks://ogc.rim.schemas.register",
    "bblocks://ogc.rim.schemas.register-item-class"
  ],
  "ldContext": "https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/context.jsonld",
  "schema": {
    "application/yaml": "https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/schema.yaml",
    "application/json": "https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/schema.json"
  },
  "id": "bblocks://ogc.rim.schemas.register-item"
}
```

#### ttl
```ttl
@prefix bblocks: <https://www.opengis.net/def/bblocks/> .
@prefix bbsem: <https://www.opengis.net/def/bblocks/profile/semantic-json-schema/> .
@prefix dct: <http://purl.org/dc/terms/> .
@prefix rim: <https://w3id.org/ogc/rim/> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

<bblocks://ogc.rim.schemas.register-item> a rim:RegisterItem,
        bblocks:BBlock,
        bbsem:SemanticSchemaBBlock ;
    dct:abstract "A REGISTER ITEM model with JSON/LD/RDF implementation as defined by ISO/FDIS 19135:2026." ;
    dct:created "2026-09-25T00:00:00+00:00"^^xsd:dateTime ;
    dct:hasVersion "0.2" ;
    dct:modified "2026-11-25"^^xsd:date ;
    dct:title "Register Item" ;
    rim:functionalIdentifier "ogc.rim.schemas.register-item"^^xsd:anyURI ;
    rim:itemClass bbsem:semanticSchemaItemClass ;
    rim:objectIdentifier "bblocks://ogc.rim.schemas.register-item"^^xsd:anyURI ;
    rim:publicationStatus rim:unpublished ;
    rim:validityStatus rim:valid ;
    bblocks:dependsOn <bblocks://ogc.rim.schemas.concept-version>,
        <bblocks://ogc.rim.schemas.register>,
        <bblocks://ogc.rim.schemas.register-item-class> ;
    bblocks:hasJsonLdContext <https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/context.jsonld> ;
    bblocks:hasSchema <https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/schema.json>,
        <https://ogcincubator.github.io/registered-item-model/build/annotated/rim/schemas/register-item/schema.yaml> ;
    bblocks:itemClass <https://www.opengis.net/def/bblocks/item-class/schema> ;
    bblocks:status <http://www.opengis.net/def/status/under-development> .


```

## Schema

```yaml
$schema: https://json-schema.org/draft/2020-12/schema
title: Semantically annotated JSON Schema building block register entry
description: STUB. Entry requirements for semantically annotated JSON Schema building
  blocks.
allOf:
- $ref: https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/bblock-model/schema.yaml
- type: object
  required:
  - schema
  - ldContext
  properties:
    itemClass:
      enum:
      - schema
      - datatype
  anyOf:
  - required:
    - ontology
  - required:
    - dependsOn
x-bblocks-metadata:
  itemIdentifier: ogc.bblocks.spec.profiles.semantic-json-schema
  register: https://ogcincubator.github.io/bblocks-spec/build/register.json
  version: '0.1'
  dateOfLastChange: '2026-12-14'

```

Links to the schema:

* YAML version: [schema.yaml](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/semantic-json-schema/schema.json)
* JSON version: [schema.json](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/semantic-json-schema/schema.yaml)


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
[context.jsonld](https://ogcincubator.github.io/bblocks-spec/build/annotated/bblocks/spec/profiles/semantic-json-schema/context.jsonld)

## Sources

* [JSON-LD 1.1](https://www.w3.org/TR/json-ld11/)

# For developers

The source code for this Building Block can be found in the following repository:

* URL: [https://github.com/ogcincubator/bblocks-spec](https://github.com/ogcincubator/bblocks-spec)
* Path: `_sources/profiles/semantic-json-schema`

