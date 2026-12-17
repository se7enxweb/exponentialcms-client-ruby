# ExponentialCMS::SearchPageLink

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | class, section, subtree, language, mode, ... (a chip), or spellcheck. |  |
| **label** | **String** |  |  |
| **query** | **String** | The view parameters of the search it links to, e.g. /(text)/easter. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchPageLink.new(
  type: null,
  label: null,
  query: null
)
```

