# ExponentialCMS::EditorialPreviewTokenRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **language** | **String** |  | [optional] |
| **ttl** | **Integer** | Seconds (at most MaxPreviewTokenTtl). | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialPreviewTokenRequest.new(
  language: null,
  ttl: null
)
```

