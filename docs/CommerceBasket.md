# ExponentialCMS::CommerceBasket

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **token** | **String** | Only from commerce.basket.create for an anonymous client: send it back in the header X-Exponential-Basket. |  |
| **currency** | **String** |  |  |
| **lines** | [**Array&lt;CommerceLine&gt;**](CommerceLine.md) |  |  |
| **vat** | [**Array&lt;CommerceVatGroup&gt;**](CommerceVatGroup.md) |  |  |
| **totals** | [**CommerceTotals**](CommerceTotals.md) |  |  |
| **vat_known** | **Boolean** | The VAT is known (a dynamic VAT needs the buyer&#39;s country). |  |
| **checkout_order_id** | **Integer** | The temporary order of a running checkout. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceBasket.new(
  token: null,
  currency: null,
  lines: null,
  vat: null,
  totals: null,
  vat_known: null,
  checkout_order_id: null
)
```

