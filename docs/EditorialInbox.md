# ExponentialCMS::EditorialInbox

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **items** | [**Array&lt;EditorialInboxItem&gt;**](EditorialInboxItem.md) |  |  |
| **total** | **Integer** |  |  |
| **offset** | **Integer** |  |  |
| **limit** | **Integer** |  |  |
| **waiting** | **Integer** |  |  |
| **waiting_for_me** | **Integer** |  |  |
| **unread_items** | **Integer** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialInbox.new(
  items: null,
  total: null,
  offset: null,
  limit: null,
  waiting: null,
  waiting_for_me: null,
  unread_items: null
)
```

