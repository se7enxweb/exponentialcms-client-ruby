# ExponentialCMS::ObjectsRestored

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **status** | **String** | done; waiting: a workflow of the operation holds it (approval, a later time); cancelled: a workflow refused it. |  |
| **main_node_id** | **Integer** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsRestored.new(
  content_object_id: null,
  status: null,
  main_node_id: null
)
```

