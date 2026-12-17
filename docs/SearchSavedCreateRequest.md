# ExponentialCMS::SearchSavedCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** |  |  |
| **name** | **String** | Default: the text. | [optional] |
| **section_id** | **Integer** |  | [optional] |
| **subtree_id** | **Integer** |  | [optional] |
| **folder_id** | **Integer** | A bookmark folder of the requester. | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchSavedCreateRequest.new(
  q: null,
  name: null,
  section_id: null,
  subtree_id: null,
  folder_id: null
)
```

