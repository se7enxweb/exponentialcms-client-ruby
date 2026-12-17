# ExponentialCMS::WebhooksReplayed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delivery** | **String** |  |  |
| **endpoint** | **String** |  |  |
| **queued** | **Boolean** |  |  |
| **reason** | **String** | Why it was not queued, null when it was: pending (still waiting in the outbox), not_found, endpoint_gone, event_gone (no longer in the event journal, or a test ping), recipient_only, not_wanted (the end point no longer asks for it), not_written. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksReplayed.new(
  delivery: null,
  endpoint: null,
  queued: null,
  reason: null
)
```

