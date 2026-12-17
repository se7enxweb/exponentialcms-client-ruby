# ExponentialCMS::WebhooksReplayRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **delivery** | **String** | One delivery (X-Exponential-Delivery). | [optional] |
| **endpoint** | **String** | With from and to: the deliveries of this end point. | [optional] |
| **from** | **Time** | ISO 8601, inclusive. | [optional] |
| **to** | **Time** | ISO 8601, inclusive; at most 7 days after from. | [optional] |
| **result** | **String** | Which deliveries of the range, by their last attempt. | [optional][default to &#39;gave-up&#39;] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksReplayRequest.new(
  delivery: null,
  endpoint: null,
  from: null,
  to: null,
  result: null
)
```

