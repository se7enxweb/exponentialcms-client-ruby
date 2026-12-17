# ExponentialCMS::I18nTranslation

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **locale** | **String** |  |  |
| **name** | **String** | The content name in this language. |  |
| **main** | **Boolean** |  |  |
| **modified** | **String** | ISO 8601: the last edit of this translation. |  |
| **outdated** | **Boolean** | The main language was edited after this translation. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::I18nTranslation.new(
  locale: null,
  name: null,
  main: null,
  modified: null,
  outdated: null
)
```

