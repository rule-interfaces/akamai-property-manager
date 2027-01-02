# akamai-property-manager

An unofficial interface for the Akamai API. Not affiliated with or endorsed by Akamai.

Use this package when a program reads or changes how Akamai delivers a site, through Akamai's Property Manager API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/akamai-property-manager", branch: "main")`
- `.product(name: "Akamai PropertyManager", package: "akamai-property-manager")`
- `.product(name: "Akamai PropertyManager HTTP Client", package: "akamai-property-manager")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Akamai PropertyManager Test Support", package: "akamai-property-manager")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The generated code follows Akamai's own Go client where the description differs from it, or leaves something open: the rules nested in a rule tree have their type, and `Tests/Fixtures/NOTICE.md` lists every correction with its source. `swift run --traits Generator "Akamai PropertyManager Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.

Every request is signed with EdgeGrid, by [akamai-edgegrid](https://github.com/rule-codes/akamai-edgegrid), and says whether identifiers carry their prefixes (`PAPI-Use-Prefixes`): `Akamai.PropertyManager.client(at:credential:prefixes:now:nonce:over:)` does both.

## Products

- `Akamai PropertyManager` (library)
- `Akamai PropertyManager HTTP Client` (library)
- `Akamai PropertyManager Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AkamaiPropertyManagerContracts.API.Build`

- `get(_:)`: `GET /papi/v1/build`

### `AkamaiPropertyManagerContracts.API.Bulk.Activations`

- `create(_:_:)`: `POST /papi/v1/bulk/activations`
- `get(bulkActivationId:_:)`: `GET /papi/v1/bulk/activations/{bulkActivationId}`

### `AkamaiPropertyManagerContracts.API.Bulk.PropertyVersionCreations`

- `create(_:_:)`: `POST /papi/v1/bulk/property-version-creations`
- `get(bulkCreateId:_:)`: `GET /papi/v1/bulk/property-version-creations/{bulkCreateId}`

### `AkamaiPropertyManagerContracts.API.Bulk.RulesPatchRequests`

- `create(_:_:)`: `POST /papi/v1/bulk/rules-patch-requests`
- `get(bulkPatchId:_:)`: `GET /papi/v1/bulk/rules-patch-requests/{bulkPatchId}`

### `AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequests`

- `create(_:_:)`: `POST /papi/v1/bulk/rules-search-requests`
- `get(bulkSearchId:_:)`: `GET /papi/v1/bulk/rules-search-requests/{bulkSearchId}`

### `AkamaiPropertyManagerContracts.API.Bulk.RulesSearchRequestsSynch`

- `create(_:_:)`: `POST /papi/v1/bulk/rules-search-requests-synch`

### `AkamaiPropertyManagerContracts.API.ClientSettings`

- `get(_:)`: `GET /papi/v1/client-settings`
- `replace(_:_:)`: `PUT /papi/v1/client-settings`

### `AkamaiPropertyManagerContracts.API.Contracts`

- `list(_:)`: `GET /papi/v1/contracts`

### `AkamaiPropertyManagerContracts.API.Cpcodes`

- `list(_:)`: `GET /papi/v1/cpcodes`
- `create(_:_:)`: `POST /papi/v1/cpcodes`
- `get(cpcodeId:_:)`: `GET /papi/v1/cpcodes/{cpcodeId}`

### `AkamaiPropertyManagerContracts.API.CustomBehaviors`

- `list(_:)`: `GET /papi/v1/custom-behaviors`
- `get(behaviorId:_:)`: `GET /papi/v1/custom-behaviors/{behaviorId}`

### `AkamaiPropertyManagerContracts.API.CustomOverrides`

- `list(_:)`: `GET /papi/v1/custom-overrides`
- `get(overrideId:_:)`: `GET /papi/v1/custom-overrides/{overrideId}`

### `AkamaiPropertyManagerContracts.API.Edgehostnames`

- `list(_:)`: `GET /papi/v1/edgehostnames`
- `create(_:_:)`: `POST /papi/v1/edgehostnames`
- `get(edgeHostnameId:_:)`: `GET /papi/v1/edgehostnames/{edgeHostnameId}`

### `AkamaiPropertyManagerContracts.API.Groups`

- `list(_:)`: `GET /papi/v1/groups`

### `AkamaiPropertyManagerContracts.API.Hostnames`

- `list(_:)`: `GET /papi/v1/hostnames`

### `AkamaiPropertyManagerContracts.API.Hostnames.AuditHistory`

- `list(hostname:_:)`: `GET /papi/v1/hostnames/{hostname}/audit-history`

### `AkamaiPropertyManagerContracts.API.Hostnames.CertificateChallenges`

- `create(_:_:)`: `POST /papi/v1/hostnames/certificate-challenges`

### `AkamaiPropertyManagerContracts.API.Includes`

- `list(_:)`: `GET /papi/v1/includes`
- `create(_:_:)`: `POST /papi/v1/includes`
- `get(includeId:_:)`: `GET /papi/v1/includes/{includeId}`
- `delete(includeId:_:)`: `DELETE /papi/v1/includes/{includeId}`

### `AkamaiPropertyManagerContracts.API.Includes.Activations`

- `list(includeId:_:)`: `GET /papi/v1/includes/{includeId}/activations`
- `create(includeId:_:_:)`: `POST /papi/v1/includes/{includeId}/activations`
- `get(includeId:activationId:_:)`: `GET /papi/v1/includes/{includeId}/activations/{activationId}`
- `delete(includeId:activationId:_:)`: `DELETE /papi/v1/includes/{includeId}/activations/{activationId}`

### `AkamaiPropertyManagerContracts.API.Includes.Parents`

- `list(includeId:_:)`: `GET /papi/v1/includes/{includeId}/parents`

### `AkamaiPropertyManagerContracts.API.Includes.ValidationResults.Properties.Versions`

- `get(activationId:propertyId:propertyVersion:_:)`: `GET /papi/v1/includes/validation-results/{activationId}/properties/{propertyId}/versions/{propertyVersion}`

### `AkamaiPropertyManagerContracts.API.Includes.Versions`

- `list(includeId:_:)`: `GET /papi/v1/includes/{includeId}/versions`
- `create(includeId:_:_:)`: `POST /papi/v1/includes/{includeId}/versions`
- `get(includeId:includeVersion:_:)`: `GET /papi/v1/includes/{includeId}/versions/{includeVersion}`

### `AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableBehaviors`

- `list(includeId:includeVersion:_:)`: `GET /papi/v1/includes/{includeId}/versions/{includeVersion}/available-behaviors`

### `AkamaiPropertyManagerContracts.API.Includes.Versions.AvailableCriteria`

- `list(includeId:includeVersion:_:)`: `GET /papi/v1/includes/{includeId}/versions/{includeVersion}/available-criteria`

### `AkamaiPropertyManagerContracts.API.Includes.Versions.Latest`

- `get(includeId:_:)`: `GET /papi/v1/includes/{includeId}/versions/latest`

### `AkamaiPropertyManagerContracts.API.Includes.Versions.Rules`

- `get(includeId:includeVersion:_:)`: `GET /papi/v1/includes/{includeId}/versions/{includeVersion}/rules`
- `replace(includeId:includeVersion:_:_:_:)`: `PUT /papi/v1/includes/{includeId}/versions/{includeVersion}/rules`
- `update(includeId:includeVersion:_:_:_:)`: `PATCH /papi/v1/includes/{includeId}/versions/{includeVersion}/rules`
- `head(includeId:includeVersion:_:)`: `HEAD /papi/v1/includes/{includeId}/versions/{includeVersion}/rules`

### `AkamaiPropertyManagerContracts.API.Products`

- `list(_:)`: `GET /papi/v1/products`

### `AkamaiPropertyManagerContracts.API.Products.MappingUseCases`

- `list(productId:_:)`: `GET /papi/v1/products/{productId}/mapping-use-cases`

### `AkamaiPropertyManagerContracts.API.Properties`

- `list(_:)`: `GET /papi/v1/properties`
- `create(_:_:)`: `POST /papi/v1/properties`
- `get(propertyId:_:)`: `GET /papi/v1/properties/{propertyId}`
- `delete(propertyId:_:)`: `DELETE /papi/v1/properties/{propertyId}`

### `AkamaiPropertyManagerContracts.API.Properties.Activations`

- `list(propertyId:_:)`: `GET /papi/v1/properties/{propertyId}/activations`
- `create(propertyId:_:_:)`: `POST /papi/v1/properties/{propertyId}/activations`
- `get(propertyId:activationId:_:)`: `GET /papi/v1/properties/{propertyId}/activations/{activationId}`
- `delete(propertyId:activationId:_:)`: `DELETE /papi/v1/properties/{propertyId}/activations/{activationId}`

### `AkamaiPropertyManagerContracts.API.Properties.HostnameActivations`

- `list(propertyId:_:)`: `GET /papi/v1/properties/{propertyId}/hostname-activations`
- `get(propertyId:hostnameActivationId:_:)`: `GET /papi/v1/properties/{propertyId}/hostname-activations/{hostnameActivationId}`
- `delete(propertyId:hostnameActivationId:_:)`: `DELETE /papi/v1/properties/{propertyId}/hostname-activations/{hostnameActivationId}`

### `AkamaiPropertyManagerContracts.API.Properties.Hostnames`

- `list(propertyId:_:)`: `GET /papi/v1/properties/{propertyId}/hostnames`
- `update(propertyId:_:_:)`: `PATCH /papi/v1/properties/{propertyId}/hostnames`

### `AkamaiPropertyManagerContracts.API.Properties.Hostnames.Diff`

- `list(propertyId:_:)`: `GET /papi/v1/properties/{propertyId}/hostnames/diff`

### `AkamaiPropertyManagerContracts.API.Properties.Versions`

- `list(propertyId:_:)`: `GET /papi/v1/properties/{propertyId}/versions`
- `create(propertyId:_:_:)`: `POST /papi/v1/properties/{propertyId}/versions`
- `get(propertyId:propertyVersion:_:)`: `GET /papi/v1/properties/{propertyId}/versions/{propertyVersion}`

### `AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableBehaviors`

- `list(propertyId:propertyVersion:_:)`: `GET /papi/v1/properties/{propertyId}/versions/{propertyVersion}/available-behaviors`

### `AkamaiPropertyManagerContracts.API.Properties.Versions.AvailableCriteria`

- `list(propertyId:propertyVersion:_:)`: `GET /papi/v1/properties/{propertyId}/versions/{propertyVersion}/available-criteria`

### `AkamaiPropertyManagerContracts.API.Properties.Versions.Hostnames`

- `list(propertyId:propertyVersion:_:)`: `GET /papi/v1/properties/{propertyId}/versions/{propertyVersion}/hostnames`
- `replace(propertyId:propertyVersion:_:_:_:)`: `PUT /papi/v1/properties/{propertyId}/versions/{propertyVersion}/hostnames`
- `update(propertyId:propertyVersion:_:_:_:)`: `PATCH /papi/v1/properties/{propertyId}/versions/{propertyVersion}/hostnames`

### `AkamaiPropertyManagerContracts.API.Properties.Versions.Includes`

- `list(propertyId:propertyVersion:_:)`: `GET /papi/v1/properties/{propertyId}/versions/{propertyVersion}/includes`

### `AkamaiPropertyManagerContracts.API.Properties.Versions.Latest`

- `get(propertyId:_:)`: `GET /papi/v1/properties/{propertyId}/versions/latest`

### `AkamaiPropertyManagerContracts.API.Properties.Versions.Rules`

- `get(propertyId:propertyVersion:_:)`: `GET /papi/v1/properties/{propertyId}/versions/{propertyVersion}/rules`
- `replace(propertyId:propertyVersion:_:_:_:)`: `PUT /papi/v1/properties/{propertyId}/versions/{propertyVersion}/rules`
- `update(propertyId:propertyVersion:_:_:_:)`: `PATCH /papi/v1/properties/{propertyId}/versions/{propertyVersion}/rules`
- `head(propertyId:propertyVersion:_:)`: `HEAD /papi/v1/properties/{propertyId}/versions/{propertyVersion}/rules`

### `AkamaiPropertyManagerContracts.API.RuleFormats`

- `list(_:)`: `GET /papi/v1/rule-formats`

### `AkamaiPropertyManagerContracts.API.Schemas.Products`

- `get(productId:ruleFormat:_:)`: `GET /papi/v1/schemas/products/{productId}/{ruleFormat}`

### `AkamaiPropertyManagerContracts.API.Schemas.Request`

- `get(filename:_:)`: `GET /papi/v1/schemas/request/{filename}`

### `AkamaiPropertyManagerContracts.API.Search.FindByValue`

- `find(_:_:)`: `POST /papi/v1/search/find-by-value`

## Laws

- `Akamai.PropertyManager.API.Laws.reads(_:)`

## Left out

- `GET /properties/{propertyId}/versions/{propertyVersion}/external-resources` and `/domain-challenges`, which Akamai's own Go client calls and its description does not state.
- The metadata of a version as XML: `version(3).get()` gives it as JSON.
- Another rule format than the one a rule tree is in. `HTTP.Client.header(_:)` can add an `Accept` of `application/vnd.akamai.papirules.v2023-01-05+json` to a client that only reads rule trees. Freezing a tree to a format by the `Content-Type` of a write is not offered.
- The names and options of the behaviors and criteria, which differ by product and rule format: a `RuleFeature` holds its options as JSON, and `schemas.ruleFormat(_:_:).get()` gives their schema.
- Running for another account by a setting of the client: each call takes `accountSwitchKey`.

## Notice

`Tests/Fixtures/openapi.json` is Akamai's own description, 81 operations, copied unchanged from [akamai/akamai-apis](https://github.com/akamai/akamai-apis/blob/9105c85a088f259eebdfa121fc4c3aaafc69a501/apis/papi/v1/openapi.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Akamai, which neither makes nor endorses it.
