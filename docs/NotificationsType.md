# ExponentialCMS::NotificationsType

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **label** | **String** |  |  |
| **channels** | **Array&lt;String&gt;** | Where a notification of the type goes here (usernotification.ini [Subscriptions]). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::NotificationsType.new(
  type: null,
  label: null,
  channels: null
)
```

