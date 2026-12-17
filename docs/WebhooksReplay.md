# ExponentialCMS::WebhooksReplay

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **items** | [**Array&lt;WebhooksReplayed&gt;**](WebhooksReplayed.md) |  |  |
| **more** | **Boolean** | The time range held more than 100 deliveries: replay the rest with a later from. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksReplay.new(
  items: null,
  more: null
)
```

