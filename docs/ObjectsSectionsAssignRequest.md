# ExponentialCMS::ObjectsSectionsAssignRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **scope** | **String** | subtree: everything below; inherited: below, where it has the section of the node; object: the node&#39;s object only. | [optional][default to &#39;subtree&#39;] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsSectionsAssignRequest.new(
  node_id: null,
  scope: null
)
```

