# ExponentialCMS::OperationsOperation

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **set** | **String** |  |  |
| **kind** | **String** |  |  |
| **method** | **String** |  |  |
| **path** | **String** | Below /api/content/v1. |  |
| **graphql_field** | **String** | The root field of the GraphQL API: Query.&lt;name&gt; or Mutation.&lt;name&gt;. |  |
| **summary** | **String** |  |  |
| **scope** | **String** | The API key scope it needs. |  |
| **deprecated** | **String** | Why it is deprecated; null when it is not. |  |
| **events** | **Array&lt;String&gt;** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::OperationsOperation.new(
  id: null,
  set: null,
  kind: null,
  method: null,
  path: null,
  graphql_field: null,
  summary: null,
  scope: null,
  deprecated: null,
  events: null
)
```

