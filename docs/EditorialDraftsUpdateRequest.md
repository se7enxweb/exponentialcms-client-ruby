# ExponentialCMS::EditorialDraftsUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **fields** | [**Array&lt;EditorialField&gt;**](EditorialField.md) |  |  |
| **language** | **String** | A translation of the draft (default: the language the draft was made in). | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialDraftsUpdateRequest.new(
  fields: null,
  language: null
)
```

