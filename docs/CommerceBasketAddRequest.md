# ExponentialCMS::CommerceBasketAddRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** | The product&#39;s node. |  |
| **quantity** | **Integer** |  | [optional][default to 1] |
| **options** | **Object** | Option attribute id &#x3D;&gt; choice id (ezoption, ezmultioption: choice ids by group). | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceBasketAddRequest.new(
  node_id: null,
  quantity: null,
  options: null
)
```

