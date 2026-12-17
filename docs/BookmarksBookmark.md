# ExponentialCMS::BookmarksBookmark

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **kind** | **String** | view: a system page of the administration. |  |
| **node_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **folder_id** | **Integer** | 0: the top level. |  |
| **readable** | **Boolean** | The user may read the node now. |  |
| **url** | **String** | The node&#39;s address from the root of the siteaccess. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::BookmarksBookmark.new(
  id: null,
  kind: null,
  node_id: null,
  name: null,
  folder_id: null,
  readable: null,
  url: null
)
```

