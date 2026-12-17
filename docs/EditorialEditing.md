# ExponentialCMS::EditorialEditing

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **minutes** | **Integer** | A draft changed within these minutes counts. |  |
| **items** | [**Array&lt;EditorialEditingItem&gt;**](EditorialEditingItem.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialEditing.new(
  content_object_id: null,
  minutes: null,
  items: null
)
```

