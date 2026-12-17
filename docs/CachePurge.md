# ExponentialCMS::CachePurge

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dry_run** | **Boolean** |  |  |
| **all** | **Boolean** |  |  |
| **tags** | **Array&lt;String&gt;** |  |  |
| **http** | **String** | What the HTTP cache purged (off: it is switched off). |  |
| **responses** | **String** | The response cache is expired as a whole when a purge names any tag. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CachePurge.new(
  dry_run: null,
  all: null,
  tags: null,
  http: null,
  responses: null
)
```

