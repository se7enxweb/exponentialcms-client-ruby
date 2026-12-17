# ExponentialCMS::AccountApiKeys

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **can_create** | **Boolean** |  |  |
| **max_keys** | **Integer** | Active keys a user may have; 0: no limit. |  |
| **allowed_scopes** | **Array&lt;String&gt;** |  |  |
| **expiry_days** | **Array&lt;Integer&gt;** | The lifetimes offered (0: never expires). |  |
| **items** | [**Array&lt;AccountApiKey&gt;**](AccountApiKey.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountApiKeys.new(
  can_create: null,
  max_keys: null,
  allowed_scopes: null,
  expiry_days: null,
  items: null
)
```

