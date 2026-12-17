# ExponentialCMS::ContentclassesDatatype

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **translatable** | **Boolean** |  |  |
| **searchable** | **Boolean** | The datatype can be indexed by the search engine. |  |
| **information_collector** | **Boolean** |  |  |
| **in_use** | **Integer** | Attributes of defined classes that have the datatype. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentclassesDatatype.new(
  identifier: null,
  name: null,
  translatable: null,
  searchable: null,
  information_collector: null,
  in_use: null
)
```

