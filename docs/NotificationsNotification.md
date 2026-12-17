# ExponentialCMS::NotificationsNotification

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **type** | **String** |  |  |
| **label** | **String** | The name of the type. |  |
| **source** | **String** |  |  |
| **reference** | **String** |  |  |
| **created** | **String** | ISO 8601. |  |
| **read** | **Boolean** |  |  |
| **title** | **String** |  |  |
| **text** | **String** |  |  |
| **url** | **String** | A path of this site; empty for content that is gone or hidden from the requester. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::NotificationsNotification.new(
  id: null,
  type: null,
  label: null,
  source: null,
  reference: null,
  created: null,
  read: null,
  title: null,
  text: null,
  url: null
)
```

