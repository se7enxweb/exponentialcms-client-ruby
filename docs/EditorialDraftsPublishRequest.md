# ExponentialCMS::EditorialDraftsPublishRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **expected_version** | **Integer** | The version that was published when the draft was read (the content&#39;s currentVersion). | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialDraftsPublishRequest.new(
  expected_version: null
)
```

