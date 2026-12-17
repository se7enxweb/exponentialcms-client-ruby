# ExponentialCMS::CachePurgeRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tags** | **Array&lt;String&gt;** |  | [optional] |
| **all** | **Boolean** |  | [optional][default to false] |
| **dry_run** | **Boolean** |  | [optional][default to false] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CachePurgeRequest.new(
  tags: null,
  all: null,
  dry_run: null
)
```

