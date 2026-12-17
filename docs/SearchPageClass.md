# ExponentialCMS::SearchPageClass

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **count** | **Integer** | Hits of the class; null when the engine does not count them. |  |
| **selected** | **Boolean** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchPageClass.new(
  id: null,
  identifier: null,
  name: null,
  count: null,
  selected: null
)
```

