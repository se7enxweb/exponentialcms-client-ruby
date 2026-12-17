# ExponentialCMS::AuditEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **time** | **String** | ISO 8601 UTC with milliseconds. |  |
| **name** | **String** |  |  |
| **label** | **String** |  |  |
| **channel** | **String** |  |  |
| **severity** | **String** |  |  |
| **login** | **String** |  |  |
| **user_id** | **Integer** |  |  |
| **ip** | **String** | As recorded under the privacy rules (often truncated). |  |
| **object_type** | **String** |  |  |
| **content_object_id** | **String** |  |  |
| **target_type** | **String** |  |  |
| **target_id** | **String** |  |  |
| **result** | **String** |  |  |
| **reason** | **String** |  |  |
| **request** | **String** |  |  |
| **siteaccess** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AuditEvent.new(
  id: null,
  time: null,
  name: null,
  label: null,
  channel: null,
  severity: null,
  login: null,
  user_id: null,
  ip: null,
  object_type: null,
  content_object_id: null,
  target_type: null,
  target_id: null,
  result: null,
  reason: null,
  request: null,
  siteaccess: null
)
```

