# ExponentialCMS::CacheHttp

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** | httpcache.ini [HttpCacheSettings] Enabled. |  |
| **hits** | **Integer** |  |  |
| **misses** | **Integer** |  |  |
| **stores** | **Integer** |  |  |
| **servers** | **Integer** |  |  |
| **since** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::CacheHttp.new(
  enabled: null,
  hits: null,
  misses: null,
  stores: null,
  servers: null,
  since: null
)
```

