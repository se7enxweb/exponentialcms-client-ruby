# ExponentialCMS::AccountProfileField

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **datatype** | **String** |  |  |
| **value** | **String** | The field as text; an image as the address of its original; null when empty. |  |
| **editable** | **Boolean** | accountProfileUpdate may change it ([AccountApiSettings] ProfileFieldList[]). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountProfileField.new(
  identifier: null,
  name: null,
  datatype: null,
  value: null,
  editable: null
)
```

