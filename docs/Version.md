# ExponentialCMS::Version

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **api** | **Integer** | The major version of this API. |  |
| **api_versions** | **Array&lt;Integer&gt;** |  |  |
| **openapi** | [**VersionOpenapi**](VersionOpenapi.md) |  |  |
| **schema_hash** | **String** | The hash of the OpenAPI document (X-Exponential-Schema). |  |
| **graphql** | [**VersionGraphql**](VersionGraphql.md) |  |  |
| **kernel** | **String** |  |  |
| **siteaccess** | **String** |  |  |
| **classes** | **Integer** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::Version.new(
  api: null,
  api_versions: null,
  openapi: null,
  schema_hash: null,
  graphql: null,
  kernel: null,
  siteaccess: null,
  classes: null
)
```

