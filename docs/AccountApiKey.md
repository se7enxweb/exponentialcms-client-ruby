# ExponentialCMS::AccountApiKey

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **prefix** | **String** | The visible start of the token (expk_ and the key id), not secret. |  |
| **scopes** | **Array&lt;String&gt;** |  |  |
| **site_accesses** | **Array&lt;String&gt;** |  |  |
| **status** | **String** |  |  |
| **created** | **String** |  |  |
| **expires** | **String** |  |  |
| **last_used** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountApiKey.new(
  id: null,
  name: null,
  prefix: null,
  scopes: null,
  site_accesses: null,
  status: null,
  created: null,
  expires: null,
  last_used: null
)
```

