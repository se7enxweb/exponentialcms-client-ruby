# ExponentialCMS::CollaborationItem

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
| **author_name** | **String** | The name of the user who started the item. |  |
| **is_creator** | **Boolean** |  |  |
| **is_approver** | **Boolean** |  |  |
| **unread** | **Boolean** | Not opened since it changed, or messages of others not read. |  |
| **unread_messages** | **Integer** |  |  |
| **message_count** | **Integer** |  |  |
| **group_id** | **Integer** | The requester&#39;s group the item is filed in (0: none). |  |
| **group_title** | **String** |  |  |
| **created** | **String** | ISO 8601. |  |
| **modified** | **String** | ISO 8601. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CollaborationItem.new(
  id: null,
  type: null,
  type_name: null,
  state: null,
  title: null,
  content_object_id: null,
  version: null,
  author_id: null,
  author_name: null,
  is_creator: null,
  is_approver: null,
  unread: null,
  unread_messages: null,
  message_count: null,
  group_id: null,
  group_title: null,
  created: null,
  modified: null
)
```

