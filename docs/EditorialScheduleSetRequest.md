# ExponentialCMS::EditorialScheduleSetRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **publish_at** | **Time** | ISO 8601; null or missing: now (a future date the draft carries is set to now). | [optional] |
| **take_down_at** | **Time** | ISO 8601; missing: left as it is; null: cleared. | [optional] |
| **publish** | **Boolean** | Publish the draft through content/publish: it waits for a future publish date. | [optional][default to false] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialScheduleSetRequest.new(
  publish_at: null,
  take_down_at: null,
  publish: null
)
```

