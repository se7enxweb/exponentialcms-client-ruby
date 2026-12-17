# ExponentialCMS::EditorialFormField

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **class_attribute_id** | **Integer** |  |  |
| **identifier** | **String** |  |  |
| **name** | **String** | The class attribute&#39;s name in the site&#39;s locale. |  |
| **description** | **String** |  |  |
| **datatype** | **String** |  |  |
| **category** | **String** | The class attribute&#39;s category (empty: the default one). |  |
| **required** | **Boolean** |  |  |
| **information_collector** | **Boolean** |  |  |
| **can_translate** | **Boolean** |  |  |
| **grouped_input** | **Boolean** | The datatype&#39;s edit template has several inputs (a fieldset with a legend). |  |
| **hidden** | **Boolean** | graphql.ini hides the field: no value is answered, and a client leaves the form to the PHP design. |  |
| **data_text** | **String** |  |  |
| **data_int** | **Integer** |  |  |
| **data_float** | **Float** |  |  |
| **account** | [**EditorialFormFieldAccount**](EditorialFormFieldAccount.md) |  |  |
| **settings** | [**EditorialFormFieldSettings**](EditorialFormFieldSettings.md) |  |  |
| **state** | **Object** | What the datatype&#39;s edit template reads beyond the stored columns (expApiFormFieldState); null: the datatype answers none. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialFormField.new(
  id: null,
  class_attribute_id: null,
  identifier: null,
  name: null,
  description: null,
  datatype: null,
  category: null,
  required: null,
  information_collector: null,
  can_translate: null,
  grouped_input: null,
  hidden: null,
  data_text: null,
  data_int: null,
  data_float: null,
  account: null,
  settings: null,
  state: null
)
```

