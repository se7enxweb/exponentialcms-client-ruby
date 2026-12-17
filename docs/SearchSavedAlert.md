# ExponentialCMS::SearchSavedAlert

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **enabled** | **Boolean** |  |  |
| **since** | **String** | ISO 8601: hits published after this are new. |  |
| **last_checked** | **String** | ISO 8601: the last run. |  |
| **last_notified** | **String** | ISO 8601: the last notice. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SearchSavedAlert.new(
  id: null,
  enabled: null,
  since: null,
  last_checked: null,
  last_notified: null
)
```

