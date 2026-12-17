# ExponentialCMS::FeedsFeed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The access URL part: rss/feed/&lt;name&gt;. |  |
| **title** | **String** |  |  |
| **description** | **String** |  |  |
| **format** | **String** | The format of the public address: 1.0, 2.0, ATOM, ITUNES or OPML. |  |
| **url** | **String** | The public address of the feed in its own format. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::FeedsFeed.new(
  name: null,
  title: null,
  description: null,
  format: null,
  url: null
)
```

