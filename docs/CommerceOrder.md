# ExponentialCMS::CommerceOrder

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **order_nr** | **Integer** |  |  |
| **created** | **String** |  |  |
| **status** | **String** |  |  |
| **status_modified** | **String** |  |  |
| **archived** | **Boolean** |  |  |
| **currency** | **String** |  |  |
| **total_inc_vat** | **Float** |  |  |
| **total_ex_vat** | **Float** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceOrder.new(
  id: null,
  order_nr: null,
  created: null,
  status: null,
  status_modified: null,
  archived: null,
  currency: null,
  total_inc_vat: null,
  total_ex_vat: null
)
```

