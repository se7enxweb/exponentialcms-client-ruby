# ExponentialCMS::UsersList

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **total** | **Integer** |  |  |
| **offset** | **Integer** |  |  |
| **limit** | **Integer** |  |  |
| **email_shown** | **Boolean** | The requester sees e-mail addresses (role/assign). |  |
| **items** | [**Array&lt;UsersSummary&gt;**](UsersSummary.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UsersList.new(
  total: null,
  offset: null,
  limit: null,
  email_shown: null,
  items: null
)
```

