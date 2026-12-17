# ExponentialCMS::ContentclassesSummary

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **identifier** | **String** |  |  |
| **remote_id** | **String** |  |  |
| **name** | **String** |  |  |
| **groups** | [**Array&lt;ContentclassesGroupRef&gt;**](ContentclassesGroupRef.md) |  |  |
| **container** | **Boolean** |  |  |
| **always_available** | **Boolean** |  |  |
| **attribute_count** | **Integer** |  |  |
| **object_count** | **Integer** | Published objects of the class. |  |
| **in_api** | **Boolean** | The content API (/api/content/v1/classes, GraphQL) serves the class. |  |
| **modified** | **Time** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentclassesSummary.new(
  id: null,
  identifier: null,
  remote_id: null,
  name: null,
  groups: null,
  container: null,
  always_available: null,
  attribute_count: null,
  object_count: null,
  in_api: null,
  modified: null
)
```

