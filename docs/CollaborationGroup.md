# ExponentialCMS::CollaborationGroup

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **parent_id** | **Integer** | 0: a group at the top. |  |
| **title** | **String** |  |  |
| **depth** | **Integer** |  |  |
| **is_main** | **Boolean** | The main group: where new items land; never renamed or deleted. |  |
| **items** | **Integer** |  |  |
| **unread_items** | **Integer** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CollaborationGroup.new(
  id: null,
  parent_id: null,
  title: null,
  depth: null,
  is_main: null,
  items: null,
  unread_items: null
)
```

