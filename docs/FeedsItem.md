# ExponentialCMS::FeedsItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **url** | **String** |  |  |
| **title** | **String** |  |  |
| **content_html** | **String** | The item&#39;s text as the feed carries it. |  |
| **summary** | **String** |  |  |
| **date_published** | **String** |  |  |
| **date_modified** | **String** |  |  |
| **authors** | [**Array&lt;FeedsAuthor&gt;**](FeedsAuthor.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::FeedsItem.new(
  id: null,
  url: null,
  title: null,
  content_html: null,
  summary: null,
  date_published: null,
  date_modified: null,
  authors: null
)
```

