# ExponentialCMS::UrlaliasesWildcardsAddRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **source** | **String** |  |  |
| **destination** | **String** |  |  |
| **redirect** | **Boolean** | true: the visitor is redirected (301); false: the destination is shown at the address. | [optional][default to false] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::UrlaliasesWildcardsAddRequest.new(
  source: null,
  destination: null,
  redirect: null
)
```

