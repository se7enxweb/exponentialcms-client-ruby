# ExponentialCMS::WorkflowsProcesses

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  |  |
| **total** | **Integer** |  |  |
| **offset** | **Integer** |  |  |
| **limit** | **Integer** |  |  |
| **summary** | [**WorkflowsSummary**](WorkflowsSummary.md) |  |  |
| **items** | [**Array&lt;WorkflowsProcess&gt;**](WorkflowsProcess.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WorkflowsProcesses.new(
  status: null,
  total: null,
  offset: null,
  limit: null,
  summary: null,
  items: null
)
```

