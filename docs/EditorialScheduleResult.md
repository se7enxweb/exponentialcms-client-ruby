# ExponentialCMS::EditorialScheduleResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **publish_at** | **String** | The publish date the draft carries now (ISO 8601). |  |
| **take_down_at** | **String** | The take-down date the draft carries now. |  |
| **deferred** | **Boolean** | Publishing waits for the publish date. |  |
| **status** | **String** | draft: not published (publish false); pending: waiting for the date or an approval. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialScheduleResult.new(
  content_object_id: null,
  version: null,
  publish_at: null,
  take_down_at: null,
  deferred: null,
  status: null
)
```

