# ExponentialCMS::Tag

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **keyword** | **String** |  |  |
| **remote_id** | **String** |  |  |
| **parent_id** | **Integer** | 0 for a top tag. |  |
| **main_tag_id** | **Integer** | The tag this one is a synonym of (0: none). |  |
| **depth** | **Integer** |  |  |
| **path_string** | **String** |  |  |
| **languages** | **Array&lt;String&gt;** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::Tag.new(
  id: null,
  keyword: null,
  remote_id: null,
  parent_id: null,
  main_tag_id: null,
  depth: null,
  path_string: null,
  languages: null
)
```

