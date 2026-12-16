# ExponentialCMS::ContentPage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **items** | [**Array&lt;Content&gt;**](Content.md) |  |  |
| **total** | **Integer** |  |  |
| **limit** | **Integer** |  |  |
| **offset** | **Integer** |  |  |
| **next_cursor** | **String** | Pass as cursor for the next page; null on the last. |  |
| **links** | [**PageLinks**](PageLinks.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentPage.new(
  items: null,
  total: null,
  limit: null,
  offset: null,
  next_cursor: null,
  links: null
)
```

