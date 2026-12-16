# ExponentialCMS::ContentClassField

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **description** | **String** |  | [optional] |
| **datatype** | **String** |  |  |
| **required** | **Boolean** |  |  |
| **translatable** | **Boolean** |  |  |
| **searchable** | **Boolean** |  |  |
| **options** | [**Array&lt;SelectionOption&gt;**](SelectionOption.md) |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentClassField.new(
  identifier: null,
  name: null,
  description: null,
  datatype: null,
  required: null,
  translatable: null,
  searchable: null,
  options: null
)
```

