# ExponentialCMS::NotificationsMarkAllReadRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | A notification type, &lt;source&gt;.&lt;event&gt; (search.saved_matched ...). | [optional] |
| **source** | **String** |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::NotificationsMarkAllReadRequest.new(
  type: null,
  source: null
)
```

