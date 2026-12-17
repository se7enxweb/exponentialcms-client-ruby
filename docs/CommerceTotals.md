# ExponentialCMS::CommerceTotals

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **lines** | **Integer** |  |  |
| **quantity** | **Integer** |  |  |
| **total_inc_vat** | **Float** | Lines and shipping. |  |
| **total_ex_vat** | **Float** |  |  |
| **vat** | **Float** |  |  |
| **shipping_inc_vat** | **Float** | By the shipping handler (shop.ini); null: none. |  |
| **shipping_ex_vat** | **Float** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceTotals.new(
  lines: null,
  quantity: null,
  total_inc_vat: null,
  total_ex_vat: null,
  vat: null,
  shipping_inc_vat: null,
  shipping_ex_vat: null
)
```

