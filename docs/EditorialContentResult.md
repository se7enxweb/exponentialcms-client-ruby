# ExponentialCMS::EditorialContentResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | PENDING: a workflow holds it; CANCELLED: nothing changed. |  |
| **content_id** | **Integer** |  |  |
| **node_id** | **Integer** | The location changed or made. |  |
| **version** | **Integer** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialContentResult.new(
  status: null,
  content_id: null,
  node_id: null,
  version: null
)
```

