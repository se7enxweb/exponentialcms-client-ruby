# ExponentialCMS::HealthWebhook

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **endpoint** | **String** |  |  |
| **waiting** | **Integer** |  |  |
| **failed** | **Integer** |  |  |
| **last_result** | **String** |  | [optional] |
| **last_time** | **Integer** |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::HealthWebhook.new(
  endpoint: null,
  waiting: null,
  failed: null,
  last_result: null,
  last_time: null
)
```

