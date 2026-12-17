# ExponentialCMS::RolesAssignment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **content_id** | **Integer** | The user or user group; null when it is gone. |  |
| **name** | **String** |  |  |
| **limitation** | **String** | Subtree or Section; null: the whole site. |  |
| **limitation_value** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::RolesAssignment.new(
  id: null,
  content_id: null,
  name: null,
  limitation: null,
  limitation_value: null
)
```

