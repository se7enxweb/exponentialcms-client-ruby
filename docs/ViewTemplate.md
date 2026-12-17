# ExponentialCMS::ViewTemplate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **source** | **String** |  |  |
| **file** | **String** | From the installation root; null when no design has the template. |  |
| **design** | **String** |  |  |
| **overridden** | **Boolean** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ViewTemplate.new(
  source: null,
  file: null,
  design: null,
  overridden: null
)
```

