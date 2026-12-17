# ExponentialCMS::ObjectsTrashItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **main_node_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **node_id** | **Integer** |  |  |
| **trashed** | **String** |  |  |
| **original_parent_node_id** | **Integer** |  |  |
| **original_path** | **String** | Where it was: the path of its parent then. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsTrashItem.new(
  content_object_id: null,
  main_node_id: null,
  name: null,
  class_identifier: null,
  node_id: null,
  trashed: null,
  original_parent_node_id: null,
  original_path: null
)
```

