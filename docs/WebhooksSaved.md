# ExponentialCMS::WebhooksSaved

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **endpoint** | [**WebhooksEndpoint**](WebhooksEndpoint.md) |  |  |
| **secret** | **String** | A new signing secret, shown this once and never again; null when the stored secret stays. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksSaved.new(
  endpoint: null,
  secret: null
)
```

