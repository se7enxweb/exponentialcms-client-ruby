# ExponentialCMS::SearchPageHit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **content_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **class_name** | **String** |  |  |
| **url_alias** | **String** | The URL alias of the location, without a leading slash. |  |
| **published** | **String** | ISO 8601. |  |
| **exposed** | **Boolean** | The content API serves the class to the requester (its fields can be read there). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchPageHit.new(
  node_id: null,
  content_id: null,
  name: null,
  class_identifier: null,
  class_name: null,
  url_alias: null,
  published: null,
  exposed: null
)
```

