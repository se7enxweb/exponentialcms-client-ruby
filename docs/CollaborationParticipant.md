# ExponentialCMS::CollaborationParticipant

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** | The user id, or the user group&#39;s object id. |  |
| **type** | **String** |  |  |
| **role** | **String** |  |  |
| **name** | **String** | The user&#39;s or group&#39;s name; null when it is gone. |  |
| **is_me** | **Boolean** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CollaborationParticipant.new(
  id: null,
  type: null,
  role: null,
  name: null,
  is_me: null
)
```

