# ExponentialCMS::WebhooksDelivery

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **time** | **String** | ISO 8601. |  |
| **delivery** | **String** | The delivery id (X-Exponential-Delivery), the same on every attempt. |  |
| **endpoint** | **String** |  |  |
| **event** | **String** |  |  |
| **event_id** | **String** |  |  |
| **content_object_id** | **Integer** |  |  |
| **attempt** | **Integer** |  |  |
| **status** | **Integer** | The HTTP status of the receiver; 0 when none answered. |  |
| **ms** | **Integer** |  |  |
| **result** | **String** |  |  |
| **error** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksDelivery.new(
  time: null,
  delivery: null,
  endpoint: null,
  event: null,
  event_id: null,
  content_object_id: null,
  attempt: null,
  status: null,
  ms: null,
  result: null,
  error: null
)
```

