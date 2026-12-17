# ExponentialCMS::I18nStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **main_language** | **String** |  |  |
| **always_available** | **Boolean** | Shown in its main language where a translation is missing. |  |
| **translations** | [**Array&lt;I18nTranslation&gt;**](I18nTranslation.md) |  |  |
| **missing** | **Array&lt;String&gt;** | Languages of the siteaccess without a translation. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::I18nStatus.new(
  content_id: null,
  main_language: null,
  always_available: null,
  translations: null,
  missing: null
)
```

