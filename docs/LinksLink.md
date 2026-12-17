# ExponentialCMS::LinksLink

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **url** | **String** |  |  |
| **valid** | **Boolean** | false: the link check (or an editor) found it broken. |  |
| **last_checked** | **String** | ISO 8601; null: never checked. |  |
| **modified** | **String** | ISO 8601: the last change of the address or its state. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::LinksLink.new(
  id: null,
  url: null,
  valid: null,
  last_checked: null,
  modified: null
)
```

