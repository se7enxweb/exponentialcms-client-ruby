# ExponentialCMS::CommerceProductDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **content_object_id** | **Integer** |  |  |
| **parent_node_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **url_alias** | **String** |  |  |
| **published** | **String** |  |  |
| **price** | [**CommercePrice**](CommercePrice.md) |  |  |
| **has_options** | **Boolean** |  |  |
| **number** | **String** | The product number (attribute product_number). |  |
| **fields** | **Object** | Text, number and rich text fields as plain text, by attribute identifier. |  |
| **options** | [**Array&lt;CommerceOption&gt;**](CommerceOption.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceProductDetail.new(
  node_id: null,
  content_object_id: null,
  parent_node_id: null,
  name: null,
  class_identifier: null,
  url_alias: null,
  published: null,
  price: null,
  has_options: null,
  number: null,
  fields: null,
  options: null
)
```

