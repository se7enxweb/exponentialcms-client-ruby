# ExponentialCMS::NotificationsTypePreference

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **label** | **String** |  |  |
| **channels** | [**Array&lt;NotificationsChannelPreference&gt;**](NotificationsChannelPreference.md) | The channels the site sends the type to; only these can be switched. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::NotificationsTypePreference.new(
  type: null,
  label: null,
  channels: null
)
```

