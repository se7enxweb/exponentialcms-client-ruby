# ExponentialCMS::AccountMe

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** | The content id of the user. |  |
| **login** | **String** |  |  |
| **email** | **String** |  |  |
| **name** | **String** |  |  |
| **groups** | [**Array&lt;AccountGroup&gt;**](AccountGroup.md) |  |  |
| **signed_in_with** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountMe.new(
  id: null,
  login: null,
  email: null,
  name: null,
  groups: null,
  signed_in_with: null
)
```

