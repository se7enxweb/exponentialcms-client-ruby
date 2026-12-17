# ExponentialCMS::CollaborationItems

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **items** | [**Array&lt;CollaborationItem&gt;**](CollaborationItem.md) |  |  |
| **total** | **Integer** |  |  |
| **offset** | **Integer** |  |  |
| **limit** | **Integer** |  |  |
| **unread_items** | **Integer** | Every unread item of the requester, whatever the filters. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CollaborationItems.new(
  items: null,
  total: null,
  offset: null,
  limit: null,
  unread_items: null
)
```

