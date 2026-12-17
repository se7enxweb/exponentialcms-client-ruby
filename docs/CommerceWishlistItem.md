# ExponentialCMS::CommerceWishlistItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **content_object_id** | **Integer** |  |  |
| **node_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **count** | **Integer** | How many the list keeps of it (the wish list page&#39;s count field). |  |
| **options** | [**Array&lt;CommerceLineOption&gt;**](CommerceLineOption.md) |  |  |
| **price** | [**CommercePrice**](CommercePrice.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceWishlistItem.new(
  id: null,
  content_object_id: null,
  node_id: null,
  name: null,
  count: null,
  options: null,
  price: null
)
```

