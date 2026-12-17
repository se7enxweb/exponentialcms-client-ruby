# ExponentialCMS::AccountApiKeysCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **scopes** | **Array&lt;String&gt;** |  |  |
| **days** | **Integer** | One of expiryDays; 0: never expires, where offered. |  |
| **site_accesses** | **Array&lt;String&gt;** |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountApiKeysCreateRequest.new(
  name: null,
  scopes: null,
  days: null,
  site_accesses: null
)
```

