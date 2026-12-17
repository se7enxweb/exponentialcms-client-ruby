# ExponentialCMS::EditorialField

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** | The attribute identifier. |  |
| **value** | **String** | The value in the string format of the datatype. | [optional] |
| **format** | **String** | Rich text only: TEXT or HTML. | [optional][default to &#39;RAW&#39;] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialField.new(
  identifier: null,
  value: null,
  format: null
)
```

