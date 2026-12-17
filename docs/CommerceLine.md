# ExponentialCMS::CommerceLine

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **content_object_id** | **Integer** |  |  |
| **node_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **count** | **Integer** |  |  |
| **unit_inc_vat** | **Float** |  |  |
| **unit_ex_vat** | **Float** |  |  |
| **vat_percent** | **Float** |  |  |
| **discount_percent** | **Float** |  |  |
| **total_inc_vat** | **Float** |  |  |
| **total_ex_vat** | **Float** |  |  |
| **options** | [**Array&lt;CommerceLineOption&gt;**](CommerceLineOption.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceLine.new(
  id: null,
  content_object_id: null,
  node_id: null,
  name: null,
  count: null,
  unit_inc_vat: null,
  unit_ex_vat: null,
  vat_percent: null,
  discount_percent: null,
  total_inc_vat: null,
  total_ex_vat: null,
  options: null
)
```

