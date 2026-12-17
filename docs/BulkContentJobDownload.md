# ExponentialCMS::BulkContentJobDownload

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** | The file, without signing in, until expires: a capability, do not share it. |  |
| **expires** | **String** | ISO 8601. |  |
| **name** | **String** |  |  |
| **format** | **String** |  |  |
| **bytes** | **Integer** |  |  |
| **sha256** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::BulkContentJobDownload.new(
  url: null,
  expires: null,
  name: null,
  format: null,
  bytes: null,
  sha256: null
)
```

