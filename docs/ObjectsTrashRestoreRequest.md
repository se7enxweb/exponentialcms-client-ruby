# ExponentialCMS::ObjectsTrashRestoreRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **parent_node_id** | **Integer** | Below this node instead of the original parent (needed when that is gone). | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsTrashRestoreRequest.new(
  parent_node_id: null
)
```

