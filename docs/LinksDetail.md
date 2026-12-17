# ExponentialCMS::LinksDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **url** | **String** |  |  |
| **valid** | **Boolean** | false: the link check (or an editor) found it broken. |  |
| **last_checked** | **String** | ISO 8601; null: never checked. |  |
| **modified** | **String** | ISO 8601: the last change of the address or its state. |  |
| **usages** | [**Array&lt;LinksUsage&gt;**](LinksUsage.md) | Published versions that link to it, of content the requester may read. |  |
| **hidden_usages** | **Integer** | Uses in content the requester may not read. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::LinksDetail.new(
  id: null,
  url: null,
  valid: null,
  last_checked: null,
  modified: null,
  usages: null,
  hidden_usages: null
)
```

