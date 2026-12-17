# ExponentialCMS::AccountProfile

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **_class** | **String** |  |  |
| **fields** | [**Array&lt;AccountProfileField&gt;**](AccountProfileField.md) |  |  |
| **avatar_field** | **String** | The image field of the picture; null when the site has none. |  |
| **avatar** | [**AccountAvatar**](AccountAvatar.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountProfile.new(
  id: null,
  _class: null,
  fields: null,
  avatar_field: null,
  avatar: null
)
```

