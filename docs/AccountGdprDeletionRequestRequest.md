# ExponentialCMS::AccountGdprDeletionRequestRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **current_password** | **String** |  |  |
| **confirm_login** | **String** | The login of the account, typed again. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountGdprDeletionRequestRequest.new(
  current_password: null,
  confirm_login: null
)
```

