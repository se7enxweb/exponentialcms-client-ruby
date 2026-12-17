# ExponentialCMS::WebhooksSecret

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **secret** | **String** | The new signing secret, shown this once and never again. |  |
| **grace_until** | **String** | ISO 8601: until then every delivery is signed with the old secret too (two sha256&#x3D; values); null: the old secret is gone now. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksSecret.new(
  name: null,
  secret: null,
  grace_until: null
)
```

