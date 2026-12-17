# ExponentialCMS::UrlaliasesNodeAddRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **_alias** | **String** |  |  |
| **language** | **String** | A locale, e.g. eng-US. |  |
| **at_root** | **Boolean** | Place the alias at the top instead of below the node&#39;s parent. | [optional][default to false] |
| **redirects** | **Boolean** |  | [optional][default to false] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UrlaliasesNodeAddRequest.new(
  _alias: null,
  language: null,
  at_root: null,
  redirects: null
)
```

