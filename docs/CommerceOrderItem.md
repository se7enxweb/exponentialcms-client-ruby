# ExponentialCMS::CommerceOrderItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | shipping, discount ... |  |
| **description** | **String** |  |  |
| **price_inc_vat** | **Float** |  |  |
| **price_ex_vat** | **Float** |  |  |
| **vat_percent** | **Float** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceOrderItem.new(
  type: null,
  description: null,
  price_inc_vat: null,
  price_ex_vat: null,
  vat_percent: null
)
```

