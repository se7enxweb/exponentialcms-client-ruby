# ExponentialCMS::EditorialLock

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **language** | **String** |  |  |
| **held** | **Boolean** | Somebody holds the object in the language now. |  |
| **user_id** | **Integer** | The holder. |  |
| **user_name** | **String** |  |  |
| **acquired** | **String** | ISO 8601. |  |
| **expires** | **String** | ISO 8601: the lock ends then unless it is extended. |  |
| **mine** | **Boolean** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialLock.new(
  content_object_id: null,
  language: null,
  held: null,
  user_id: null,
  user_name: null,
  acquired: null,
  expires: null,
  mine: null
)
```

