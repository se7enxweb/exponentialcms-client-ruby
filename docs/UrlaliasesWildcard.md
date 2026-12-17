# ExponentialCMS::UrlaliasesWildcard

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **source** | **String** | * is any text. |  |
| **destination** | **String** | {n} is the text of the n-th *. |  |
| **kind** | **String** |  |  |
| **temporary** | **Boolean** | A redirect with 302 instead of 301. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UrlaliasesWildcard.new(
  id: null,
  source: null,
  destination: null,
  kind: null,
  temporary: null
)
```

