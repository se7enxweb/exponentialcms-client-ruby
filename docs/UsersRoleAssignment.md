# ExponentialCMS::UsersRoleAssignment

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **role_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **via** | **String** | Assigned to the account itself or to a group above it. |  |
| **group_id** | **Integer** | The content object id of that group. |  |
| **group_name** | **String** |  |  |
| **limitation** | [**UsersLimitation**](UsersLimitation.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UsersRoleAssignment.new(
  role_id: null,
  name: null,
  via: null,
  group_id: null,
  group_name: null,
  limitation: null
)
```

