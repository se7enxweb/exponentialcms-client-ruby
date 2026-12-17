# ExponentialCMS::I18nCoverage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subtree** | **Integer** |  |  |
| **total** | **Integer** | Published content items in the subtree. |  |
| **languages** | [**Array&lt;I18nCoverageEntry&gt;**](I18nCoverageEntry.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::I18nCoverage.new(
  subtree: null,
  total: null,
  languages: null
)
```

