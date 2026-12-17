# ExponentialCMS::AccountEmailChange

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** | pending_confirmation: the link went to the new address; the account keeps its address until it is followed. |  |
| **email** | **String** | The new address, masked. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountEmailChange.new(
  status: null,
  email: null
)
```

