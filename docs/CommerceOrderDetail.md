# ExponentialCMS::CommerceOrderDetail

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
| **lines** | [**Array&lt;CommerceLine&gt;**](CommerceLine.md) |  |  |
| **order_items** | [**Array&lt;CommerceOrderItem&gt;**](CommerceOrderItem.md) |  |  |
| **history** | [**Array&lt;CommerceStatusChange&gt;**](CommerceStatusChange.md) | The status changes, newest first. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceOrderDetail.new(
  id: null,
  order_nr: null,
  created: null,
  status: null,
  status_modified: null,
  archived: null,
  currency: null,
  total_inc_vat: null,
  total_ex_vat: null,
  lines: null,
  order_items: null,
  history: null
)
```

