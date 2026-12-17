# ExponentialCMS::EditorialVersion

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **status** | **String** |  |  |
| **creator_id** | **Integer** |  |  |
| **mine** | **Boolean** |  |  |
| **created** | **String** | ISO 8601. |  |
| **modified** | **String** | ISO 8601. |  |
| **initial_language** | **String** |  |  |
| **languages** | **Array&lt;String&gt;** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialVersion.new(
  content_object_id: null,
  version: null,
  status: null,
  creator_id: null,
  mine: null,
  created: null,
  modified: null,
  initial_language: null,
  languages: null
)
```

