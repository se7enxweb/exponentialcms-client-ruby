# ExponentialCMS::ObjectsRelation

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **main_node_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **direction** | **String** | out: this object relates to it; in: it relates to this object. |  |
| **kinds** | **Array&lt;String&gt;** |  |  |
| **attribute** | **String** | The attribute of an attribute relation (on the relating object). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsRelation.new(
  content_object_id: null,
  main_node_id: null,
  name: null,
  class_identifier: null,
  direction: null,
  kinds: null,
  attribute: null
)
```

