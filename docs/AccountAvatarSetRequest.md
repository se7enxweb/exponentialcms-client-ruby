# ExponentialCMS::AccountAvatarSetRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The file name. |  |
| **data** | **String** | The file, base64; at most [AccountApiSettings] AvatarMaxBytes. |  |
| **alternative_text** | **String** |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountAvatarSetRequest.new(
  name: null,
  data: null,
  alternative_text: null
)
```

