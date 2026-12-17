# ExponentialCMS::FormsSubmission

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **created** | **String** |  |  |
| **modified** | **String** |  |  |
| **creator_id** | **Integer** | The user who submitted it (the anonymous user for an anonymous submission). |  |
| **values** | [**Array&lt;FormsValue&gt;**](FormsValue.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::FormsSubmission.new(
  id: null,
  created: null,
  modified: null,
  creator_id: null,
  values: null
)
```

