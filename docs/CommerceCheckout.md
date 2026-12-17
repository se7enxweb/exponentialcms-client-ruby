# ExponentialCMS::CommerceCheckout

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | review: the temporary order waits for confirm; placed: the order is complete; payment: a payment gateway takes over; cancelled: the checkout stopped. |  |
| **order_id** | **Integer** |  |  |
| **account** | [**CommerceAccount**](CommerceAccount.md) |  |  |
| **lines** | [**Array&lt;CommerceLine&gt;**](CommerceLine.md) |  |  |
| **order_items** | [**Array&lt;CommerceOrderItem&gt;**](CommerceOrderItem.md) |  |  |
| **total_inc_vat** | **Float** |  |  |
| **total_ex_vat** | **Float** |  |  |
| **currency** | **String** |  |  |
| **redirect_url** | **String** | Where the buyer pays, when the gateway gives one. |  |
| **message** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceCheckout.new(
  status: null,
  order_id: null,
  account: null,
  lines: null,
  order_items: null,
  total_inc_vat: null,
  total_ex_vat: null,
  currency: null,
  redirect_url: null,
  message: null
)
```

