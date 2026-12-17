# ExponentialCMS::ViewNode

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **content_id** | **Integer** |  |  |
| **remote_id** | **String** |  |  |
| **name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **parent_node_id** | **Integer** |  |  |
| **depth** | **Integer** |  |  |
| **url_alias** | **String** | The address of the location inside the siteaccess (leading slash). |  |
| **language_code** | **String** |  |  |
| **main_node_id** | **Integer** |  |  |
| **modified** | **String** | ISO 8601. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ViewNode.new(
  id: null,
  content_id: null,
  remote_id: null,
  name: null,
  class_identifier: null,
  parent_node_id: null,
  depth: null,
  url_alias: null,
  language_code: null,
  main_node_id: null,
  modified: null
)
```

