# ExponentialCMS::EditorialScheduleTakeDown

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **available** | **Boolean** |  |  |
| **field** | **String** |  |  |
| **precision** | **String** | date or datetime. |  |
| **why** | **String** | Why not: no_wait_event, no_hide_setting. |  |
| **at** | **String** | The date the field carries (ISO 8601). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialScheduleTakeDown.new(
  available: null,
  field: null,
  precision: null,
  why: null,
  at: null
)
```

