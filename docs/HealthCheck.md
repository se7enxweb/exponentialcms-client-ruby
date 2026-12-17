# ExponentialCMS::HealthCheck

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **ok** | **Boolean** |  |  |
| **ms** | **Float** | How long the check took. | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::HealthCheck.new(
  name: null,
  ok: null,
  ms: null
)
```

