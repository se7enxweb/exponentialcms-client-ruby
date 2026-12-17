# ExponentialCMS::FormsSubmitted

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **collection_id** | **Integer** |  |  |
| **handling** | **String** |  |  |
| **mail_sent** | **Boolean** | The collector&#39;s mail was handed to the mail transport (collect.ini SendEmailList); the submission is stored either way. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::FormsSubmitted.new(
  collection_id: null,
  handling: null,
  mail_sent: null
)
```

