# ExponentialCMS::HealthReady

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  |  |
| **checks** | [**Array&lt;HealthCheck&gt;**](HealthCheck.md) | The checks by name; empty for a request without setup/system_info. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::HealthReady.new(
  status: null,
  checks: null
)
```

