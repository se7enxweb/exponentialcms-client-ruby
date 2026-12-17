# ExponentialCMS::ObjectsStatesSet

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **status** | **String** | done; waiting: a workflow of the operation holds it (approval, a later time); cancelled: a workflow refused it. |  |
| **items** | [**Array&lt;ObjectsState&gt;**](ObjectsState.md) | The states after the change. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsStatesSet.new(
  content_object_id: null,
  status: null,
  items: null
)
```

