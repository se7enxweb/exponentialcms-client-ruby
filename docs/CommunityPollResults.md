# ExponentialCMS::CommunityPollResults

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **question** | **String** |  |  |
| **total** | **Integer** |  |  |
| **choices** | [**Array&lt;CommunityChoice&gt;**](CommunityChoice.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CommunityPollResults.new(
  node_id: null,
  question: null,
  total: null,
  choices: null
)
```

