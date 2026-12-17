# ExponentialCMS::WorkflowsProcess

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **status** | [**WorkflowsStatus**](WorkflowsStatus.md) |  |  |
| **content_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **content_name** | **String** | null: the content is gone or the requester may not read it. |  |
| **content_exists** | **Boolean** |  |  |
| **user_id** | **Integer** |  |  |
| **user_name** | **String** |  |  |
| **workflow_id** | **Integer** |  |  |
| **workflow_name** | **String** |  |  |
| **step** | [**WorkflowsStep**](WorkflowsStep.md) |  |  |
| **created** | **Time** |  |  |
| **modified** | **Time** |  |  |
| **stuck** | **Boolean** | Not ended and idle for more than a day. |  |
| **approval_item_id** | **Integer** | The collaboration item of an approval it waits in. |  |
| **waiting_for** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WorkflowsProcess.new(
  id: null,
  status: null,
  content_id: null,
  version: null,
  content_name: null,
  content_exists: null,
  user_id: null,
  user_name: null,
  workflow_id: null,
  workflow_name: null,
  step: null,
  created: null,
  modified: null,
  stuck: null,
  approval_item_id: null,
  waiting_for: null
)
```

