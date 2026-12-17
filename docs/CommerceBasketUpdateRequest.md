# ExponentialCMS::CommerceBasketUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **quantity** | **Integer** |  | [optional] |
| **options** | **Object** | Option attribute id &#x3D;&gt; choice id (ezoption, ezmultioption: choice ids by group). | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceBasketUpdateRequest.new(
  quantity: null,
  options: null
)
```

