# ExponentialCMS::EditorialInboxItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **type** | **String** |  |  |
| **type_name** | **String** |  |  |
| **state** | **String** |  |  |
| **title** | **String** |  |  |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **author_id** | **Integer** |  |  |
| **is_creator** | **Boolean** |  |  |
| **is_approver** | **Boolean** |  |  |
| **unread** | **Boolean** |  |  |
| **unread_messages** | **Integer** |  |  |
| **message_count** | **Integer** |  |  |
| **group_id** | **Integer** |  |  |
| **created** | **String** | ISO 8601. |  |
| **modified** | **String** | ISO 8601. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialInboxItem.new(
  id: null,
  type: null,
  type_name: null,
  state: null,
  title: null,
  content_object_id: null,
  version: null,
  author_id: null,
  is_creator: null,
  is_approver: null,
  unread: null,
  unread_messages: null,
  message_count: null,
  group_id: null,
  created: null,
  modified: null
)
```

