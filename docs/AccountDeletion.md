# ExponentialCMS::AccountDeletion

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pending** | **Boolean** |  |  |
| **mode** | **String** | What happens when it is due: deactivate (an administrator can undo it) or remove (for good). |  |
| **requested** | **String** |  |  |
| **due** | **String** |  |  |
| **cooling_off_days** | **Integer** | Days between a request and its execution. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountDeletion.new(
  pending: null,
  mode: null,
  requested: null,
  due: null,
  cooling_off_days: null
)
```

