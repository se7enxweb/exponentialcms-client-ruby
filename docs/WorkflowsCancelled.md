# ExponentialCMS::WorkflowsCancelled

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **cancelled** | **Boolean** |  |  |
| **version_to_draft** | **Boolean** | The pending version is a draft again. |  |
| **approval_closed** | **Integer** | The collaboration item taken out of the inbox. |  |
| **message** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WorkflowsCancelled.new(
  id: null,
  cancelled: null,
  version_to_draft: null,
  approval_closed: null,
  message: null
)
```

