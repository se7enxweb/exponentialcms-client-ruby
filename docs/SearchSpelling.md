# ExponentialCMS::SearchSpelling

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query** | **String** |  |  |
| **engine** | **String** | kernel (the built-in engine) or solr (ezfind). |  |
| **supported** | **Boolean** | The engine has a spell checker; false: suggestion is always null. |  |
| **suggestion** | **String** | The corrected text; null when the text is fine or nothing better is known. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchSpelling.new(
  query: null,
  engine: null,
  supported: null,
  suggestion: null
)
```

