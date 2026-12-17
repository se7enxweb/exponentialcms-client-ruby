# ExponentialCMS::CommercePrice

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **currency** | **String** |  |  |
| **price** | **Float** | The price as entered. |  |
| **inc_vat** | **Float** |  |  |
| **ex_vat** | **Float** |  |  |
| **vat_percent** | **Float** |  |  |
| **vat_included** | **Boolean** | The entered price includes VAT. |  |
| **discount_percent** | **Float** |  |  |
| **discount_inc_vat** | **Float** |  |  |
| **discount_ex_vat** | **Float** |  |  |
| **has_discount** | **Boolean** |  |  |
| **in_currency** | [**CommerceMoney**](CommerceMoney.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommercePrice.new(
  currency: null,
  price: null,
  inc_vat: null,
  ex_vat: null,
  vat_percent: null,
  vat_included: null,
  discount_percent: null,
  discount_inc_vat: null,
  discount_ex_vat: null,
  has_discount: null,
  in_currency: null
)
```

