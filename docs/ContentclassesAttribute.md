# ExponentialCMS::ContentclassesAttribute

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **identifier** | **String** |  |  |
| **datatype** | **String** |  |  |
| **name** | **String** |  |  |
| **names** | **Hash&lt;String, String&gt;** | Language code &#x3D;&gt; text; only the languages that have one. |  |
| **description** | **String** |  |  |
| **descriptions** | **Hash&lt;String, String&gt;** | Language code &#x3D;&gt; text; only the languages that have one. |  |
| **placement** | **Integer** | The order in the edit form. |  |
| **category** | **String** | The edit form tab (content.ini [ClassAttributeSettings]); null: the default. |  |
| **required** | **Boolean** |  |  |
| **searchable** | **Boolean** |  |  |
| **translatable** | **Boolean** |  |  |
| **information_collector** | **Boolean** |  |  |
| **in_api** | **Boolean** | The content API serves the field (not in HiddenFieldList[] or HiddenDatatypeList[], the class in the API). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentclassesAttribute.new(
  id: null,
  identifier: null,
  datatype: null,
  name: null,
  names: null,
  description: null,
  descriptions: null,
  placement: null,
  category: null,
  required: null,
  searchable: null,
  translatable: null,
  information_collector: null,
  in_api: null
)
```

