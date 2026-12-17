# ExponentialCMS::NotificationsChannelPreference

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **channel** | **String** |  |  |
| **enabled** | **Boolean** | The requester gets notifications of the type on this channel. |  |
| **required** | **Boolean** | Cannot be switched off (the system channel: the list and the bell). |  |
| **available** | **Boolean** | The channel works on this installation now (an e-mail transport is set up ...). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::NotificationsChannelPreference.new(
  channel: null,
  enabled: null,
  required: null,
  available: null
)
```

