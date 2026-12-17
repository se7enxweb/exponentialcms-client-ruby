# ExponentialCMS::SearchSaved

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **q** | **String** |  |  |
| **section_id** | **Integer** |  |  |
| **subtree_id** | **Integer** |  |  |
| **folder_id** | **Integer** | The bookmark folder (0: the top level). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchSaved.new(
  id: null,
  name: null,
  q: null,
  section_id: null,
  subtree_id: null,
  folder_id: null
)
```

