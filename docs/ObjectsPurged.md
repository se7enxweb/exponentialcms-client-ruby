# ExponentialCMS::ObjectsPurged

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **purged** | **Integer** | Objects purged for good. |  |
| **skipped** | **Array&lt;Integer&gt;** | Ids that are not in the trash: untouched. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsPurged.new(
  purged: null,
  skipped: null
)
```

