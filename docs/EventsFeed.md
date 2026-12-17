# ExponentialCMS::EventsFeed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **events** | [**Array&lt;EventsEvent&gt;**](EventsEvent.md) |  |  |
| **position** | **String** | Where the next request starts (after&#x3D;). |  |
| **lost** | **Boolean** | The cursor was older than the journal files kept: events between were lost. |  |
| **more** | **Boolean** | More events wait after position: ask again at once. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EventsFeed.new(
  events: null,
  position: null,
  lost: null,
  more: null
)
```

