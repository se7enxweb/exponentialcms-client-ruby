# ExponentialCMS::WebhooksSecretRotateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **grace_seconds** | **Integer** | Seconds the old secret keeps signing beside the new one (at most 7 days); 0: it is gone at once. | [optional][default to 0] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksSecretRotateRequest.new(
  grace_seconds: null
)
```

