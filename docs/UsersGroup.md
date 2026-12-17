# ExponentialCMS::UsersGroup

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **content_object_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **parent_node_id** | **Integer** |  |  |
| **depth** | **Integer** | Below the users root: 1 for its direct groups. |  |
| **member_count** | **Integer** | Accounts placed directly in the group. |  |
| **subgroup_count** | **Integer** |  |  |
| **roles** | [**Array&lt;UsersGroupRole&gt;**](UsersGroupRole.md) | Roles assigned to the group itself. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UsersGroup.new(
  node_id: null,
  content_object_id: null,
  name: null,
  parent_node_id: null,
  depth: null,
  member_count: null,
  subgroup_count: null,
  roles: null
)
```

