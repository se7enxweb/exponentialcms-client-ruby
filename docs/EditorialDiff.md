# ExponentialCMS::EditorialDiff

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **from** | **Integer** |  |  |
| **to** | **Integer** |  |  |
| **language** | **String** |  |  |
| **changed** | **Integer** | How many fields differ. |  |
| **fields** | [**Array&lt;EditorialDiffField&gt;**](EditorialDiffField.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialDiff.new(
  content_object_id: null,
  from: null,
  to: null,
  language: null,
  changed: null,
  fields: null
)
```

