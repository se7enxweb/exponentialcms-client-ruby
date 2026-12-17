# ExponentialCMS::SearchSimilar

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **terms** | **Array&lt;String&gt;** | The words of the location that were searched for. |  |
| **hits** | [**Array&lt;SearchHit&gt;**](SearchHit.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchSimilar.new(
  node_id: null,
  terms: null,
  hits: null
)
```

