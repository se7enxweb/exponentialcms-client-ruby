# ExponentialCMS::CollaborationMessage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **author_id** | **Integer** |  |  |
| **author_name** | **String** | null when the author is gone. |  |
| **text** | **String** |  |  |
| **created** | **String** | ISO 8601. |  |
| **is_mine** | **Boolean** |  |  |
| **unread** | **Boolean** | Written by someone else after the requester last read the item. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CollaborationMessage.new(
  id: null,
  author_id: null,
  author_name: null,
  text: null,
  created: null,
  is_mine: null,
  unread: null
)
```

