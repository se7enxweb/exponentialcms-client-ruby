# ExponentialCMS::FormsField

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **type** | **String** | The datatype (ezstring, eztext, ezemail, ezinteger, ezfloat, ezboolean, ezoption ...). |  |
| **required** | **Boolean** |  |  |
| **supported** | **Boolean** | The API can submit a value for it. |  |
| **choices** | [**Array&lt;FormsChoice&gt;**](FormsChoice.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::FormsField.new(
  identifier: null,
  name: null,
  type: null,
  required: null,
  supported: null,
  choices: null
)
```

