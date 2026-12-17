# ExponentialCMS::EventsKind

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kind** | **String** |  |  |
| **origin** | **String** | content: sent without asking; explicit and package: only when asked for by name. |  |
| **description** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EventsKind.new(
  kind: null,
  origin: null,
  description: null
)
```

