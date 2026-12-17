# ExponentialCMS::SearchHit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **content_id** | **Integer** |  |  |
| **remote_id** | **String** |  |  |
| **name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **section_id** | **Integer** |  |  |
| **url_alias** | **String** | The URL alias of the location, without a leading slash. |  |
| **published** | **String** | ISO 8601. |  |
| **modified** | **String** | ISO 8601. |  |
| **highlight** | **String** | The name as HTML: escaped, the words searched for in &lt;mark&gt;. |  |
| **snippet** | **String** | A passage of a text field as HTML (escaped, the words in &lt;mark&gt;); null when no text field holds them. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchHit.new(
  node_id: null,
  content_id: null,
  remote_id: null,
  name: null,
  class_identifier: null,
  section_id: null,
  url_alias: null,
  published: null,
  modified: null,
  highlight: null,
  snippet: null
)
```

