# ExponentialCMS::UrlaliasesNode

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **names** | [**Array&lt;UrlaliasesName&gt;**](UrlaliasesName.md) |  |  |
| **total** | **Integer** | The number of custom aliases. |  |
| **offset** | **Integer** |  |  |
| **limit** | **Integer** |  |  |
| **aliases** | [**Array&lt;UrlaliasesAlias&gt;**](UrlaliasesAlias.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UrlaliasesNode.new(
  node_id: null,
  names: null,
  total: null,
  offset: null,
  limit: null,
  aliases: null
)
```

