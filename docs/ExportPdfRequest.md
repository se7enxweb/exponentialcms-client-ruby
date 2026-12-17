# ExponentialCMS::ExportPdfRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **tree** | **Boolean** | The children too (one level), as a tree export of Setup &gt; PDF export. | [optional][default to false] |
| **classes** | **Array&lt;String&gt;** | The classes of the children a tree takes (default: every class). | [optional] |
| **title** | **String** | A front page with this title (default: none). | [optional] |
| **dry_run** | **Boolean** |  | [optional][default to false] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ExportPdfRequest.new(
  node_id: null,
  tree: null,
  classes: null,
  title: null,
  dry_run: null
)
```

