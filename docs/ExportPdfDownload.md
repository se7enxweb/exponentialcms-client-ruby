# ExponentialCMS::ExportPdfDownload

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** | The PDF, without signing in, until expires: a capability, do not share it. |  |
| **expires** | **String** | ISO 8601. |  |
| **name** | **String** |  |  |
| **bytes** | **Integer** |  |  |
| **sha256** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ExportPdfDownload.new(
  url: null,
  expires: null,
  name: null,
  bytes: null,
  sha256: null
)
```

