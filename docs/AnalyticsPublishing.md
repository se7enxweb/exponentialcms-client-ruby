# ExponentialCMS::AnalyticsPublishing

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** |  |  |
| **to** | **String** |  |  |
| **total** | **Integer** |  |  |
| **days** | [**Array&lt;AnalyticsDay&gt;**](AnalyticsDay.md) | Every day of the period, also those without publishing. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AnalyticsPublishing.new(
  from: null,
  to: null,
  total: null,
  days: null
)
```

