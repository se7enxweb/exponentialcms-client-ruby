# ExponentialCMS::CommunityEntry

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **content_object_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **author** | **String** | The name of the user who wrote it (the anonymous user&#39;s for a guest). |  |
| **mine** | **Boolean** | The requester wrote it (signed in). |  |
| **hidden** | **Boolean** | Hidden by a moderator (shown to those who see hidden nodes). |  |
| **published** | **String** |  |  |
| **fields** | **Object** | The text fields by attribute identifier (subject, author, message, rating ...). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommunityEntry.new(
  node_id: null,
  content_object_id: null,
  name: null,
  author: null,
  mine: null,
  hidden: null,
  published: null,
  fields: null
)
```

