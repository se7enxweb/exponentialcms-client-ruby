# ExponentialCMS::ContentClass

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **description** | **String** |  | [optional] |
| **schema** | **String** | Its component schema in this document. |  |
| **graphql_type** | **String** |  |  |
| **container** | **Boolean** |  |  |
| **fields** | [**Array&lt;ContentClassField&gt;**](ContentClassField.md) |  |  |
| **items_href** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentClass.new(
  identifier: null,
  name: null,
  description: null,
  schema: null,
  graphql_type: null,
  container: null,
  fields: null,
  items_href: null
)
```

