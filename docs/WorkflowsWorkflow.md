# ExponentialCMS::WorkflowsWorkflow

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **enabled** | **Boolean** |  |  |
| **event_count** | **Integer** |  |  |
| **groups** | [**Array&lt;WorkflowsGroup&gt;**](WorkflowsGroup.md) |  |  |
| **modified** | **Time** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WorkflowsWorkflow.new(
  id: null,
  name: null,
  enabled: null,
  event_count: null,
  groups: null,
  modified: null
)
```

