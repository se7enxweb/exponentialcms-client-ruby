# ExponentialCMS::WorkflowsDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **enabled** | **Boolean** |  |  |
| **event_count** | **Integer** |  |  |
| **groups** | [**Array&lt;WorkflowsGroup&gt;**](WorkflowsGroup.md) |  |  |
| **modified** | **Time** |  |  |
| **events** | [**Array&lt;WorkflowsEvent&gt;**](WorkflowsEvent.md) |  |  |
| **triggers** | [**Array&lt;WorkflowsTrigger&gt;**](WorkflowsTrigger.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WorkflowsDetail.new(
  id: null,
  name: null,
  enabled: null,
  event_count: null,
  groups: null,
  modified: null,
  events: null,
  triggers: null
)
```

