# ExponentialCMS::AuditChain

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **channel** | **String** |  |  |
| **result** | **String** | ok, broken or unchecked (from the last exp:audit verify). |  |
| **files** | **Integer** |  |  |
| **first_break** | **String** |  |  |
| **verified_at** | **String** |  |  |
| **partial** | **Boolean** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AuditChain.new(
  channel: null,
  result: null,
  files: null,
  first_break: null,
  verified_at: null,
  partial: null
)
```

