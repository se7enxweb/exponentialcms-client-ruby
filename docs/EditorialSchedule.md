# ExponentialCMS::EditorialSchedule

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **publish** | [**EditorialSchedulePublish**](EditorialSchedulePublish.md) |  |  |
| **take_down** | [**EditorialScheduleTakeDown**](EditorialScheduleTakeDown.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialSchedule.new(
  content_object_id: null,
  publish: null,
  take_down: null
)
```

