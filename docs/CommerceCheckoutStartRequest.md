# ExponentialCMS::CommerceCheckoutStartRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **first_name** | **String** |  |  |
| **last_name** | **String** |  |  |
| **email** | **String** |  |  |
| **street1** | **String** |  | [optional] |
| **street2** | **String** |  | [optional] |
| **zip** | **String** |  | [optional] |
| **city** | **String** |  | [optional] |
| **state** | **String** |  | [optional] |
| **country** | **String** |  | [optional] |
| **phone** | **String** |  | [optional] |
| **comment** | **String** |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommerceCheckoutStartRequest.new(
  first_name: null,
  last_name: null,
  email: null,
  street1: null,
  street2: null,
  zip: null,
  city: null,
  state: null,
  country: null,
  phone: null,
  comment: null
)
```

