# ExponentialCMS::ExportPdfJob

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **state** | **String** |  |  |
| **node_id** | **Integer** |  |  |
| **tree** | **Boolean** |  |  |
| **mine** | **Boolean** |  |  |
| **created** | **String** | ISO 8601. |  |
| **finished** | **String** |  |  |
| **done** | **Integer** |  |  |
| **total** | **Integer** |  |  |
| **percent** | **Integer** |  |  |
| **error** | **String** |  |  |
| **bytes** | **Integer** | The size of the PDF once it is done. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ExportPdfJob.new(
  id: null,
  state: null,
  node_id: null,
  tree: null,
  mine: null,
  created: null,
  finished: null,
  done: null,
  total: null,
  percent: null,
  error: null,
  bytes: null
)
```

