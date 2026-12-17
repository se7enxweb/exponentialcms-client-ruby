# ExponentialCMS::AccountRevokedApiKey

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **revoked** | **Boolean** | false when it was revoked before. |  |
| **key** | [**AccountApiKey**](AccountApiKey.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountRevokedApiKey.new(
  revoked: null,
  key: null
)
```

