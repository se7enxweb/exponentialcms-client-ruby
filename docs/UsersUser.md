# ExponentialCMS::UsersUser

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** | The content object id of the account. |  |
| **login** | **String** |  |  |
| **email** | **String** | Only for a requester who may assign roles (role/assign); null otherwise. |  |
| **name** | **String** |  |  |
| **states** | **Array&lt;String&gt;** | The most pressing first; active when none applies. |  |
| **enabled** | **Boolean** |  |  |
| **unactivated** | **Boolean** | Disabled and still waiting for its activation. |  |
| **locked** | **Boolean** | More failed sign-ins than [UserSettings] MaxNumberOfFailedLogin allows. |  |
| **failed_login_attempts** | **Integer** |  |  |
| **login_count** | **Integer** |  |  |
| **last_login** | **Time** | The last sign-in or the last request after a longer pause; null: never. |  |
| **idle_days** | **Integer** | Whole days since lastLogin; null: never. |  |
| **object** | **String** | The state of the account&#39;s content object. |  |
| **main_node_id** | **Integer** |  |  |
| **groups** | [**Array&lt;UsersGroupRef&gt;**](UsersGroupRef.md) | The parents of its locations. |  |
| **roles** | **Array&lt;String&gt;** | The names of the roles assigned to it or to a group above it. |  |
| **shared_login** | **Integer** | How many listed accounts have this login, in any case (1: only this one). |  |
| **shared_email** | **Integer** | How many listed accounts have this address (1: only this one); null without role/assign. |  |
| **max_login** | **Integer** | Simultaneous sign-ins allowed; null: no limit. |  |
| **created** | **Time** |  |  |
| **modified** | **Time** |  |  |
| **role_assignments** | [**Array&lt;UsersRoleAssignment&gt;**](UsersRoleAssignment.md) |  |  |
| **fields** | [**Array&lt;UsersField&gt;**](UsersField.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UsersUser.new(
  id: null,
  login: null,
  email: null,
  name: null,
  states: null,
  enabled: null,
  unactivated: null,
  locked: null,
  failed_login_attempts: null,
  login_count: null,
  last_login: null,
  idle_days: null,
  object: null,
  main_node_id: null,
  groups: null,
  roles: null,
  shared_login: null,
  shared_email: null,
  max_login: null,
  created: null,
  modified: null,
  role_assignments: null,
  fields: null
)
```

