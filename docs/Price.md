# ExponentialCMS::Price

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **price** | **Float** |  |  |
| **inc_vat** | **Float** |  |  |
| **ex_vat** | **Float** |  |  |
| **vat_percent** | **Float** |  |  |
| **has_discount** | **Boolean** | Whether a discount of the reader applies (eZDiscount rules). |  |
| **discount_percent** | **Float** | The reader&#39;s discount in percent; 0 without one. |  |
| **discount_inc_vat** | **Float** | The price with VAT after the reader&#39;s discount. |  |
| **discount_ex_vat** | **Float** | The price without VAT after the reader&#39;s discount. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::Price.new(
  price: null,
  inc_vat: null,
  ex_vat: null,
  vat_percent: null,
  has_discount: null,
  discount_percent: null,
  discount_inc_vat: null,
  discount_ex_vat: null
)
```

