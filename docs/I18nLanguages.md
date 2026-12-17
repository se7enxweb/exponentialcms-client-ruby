# ExponentialCMS::I18nLanguages

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **siteaccess** | **String** |  |  |
| **fallback** | [**Array&lt;I18nLanguage&gt;**](I18nLanguage.md) | SiteLanguageList[]: the first is the main language of the siteaccess, then the order missing translations fall back through. |  |
| **show_untranslated** | **Boolean** | Content in none of these languages is shown in its own main language. |  |
| **all** | [**Array&lt;I18nLanguage&gt;**](I18nLanguage.md) | Every content language of the installation. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::I18nLanguages.new(
  siteaccess: null,
  fallback: null,
  show_untranslated: null,
  all: null
)
```

