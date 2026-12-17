# ExponentialCMS::AccountExportRow

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **login** | **String** |  |  |
| **email** | **String** |  |  |
| **first_name** | **String** |  |  |
| **last_name** | **String** |  |  |
| **name** | **String** |  |  |
| **enabled** | **Boolean** |  |  |
| **states** | **String** | Separated by |. |  |
| **groups** | **String** | Node ids separated by |. |  |
| **main_group** | **Integer** |  |  |
| **last_visit** | **String** |  |  |
| **login_count** | **Integer** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountExportRow.new(
  id: null,
  login: null,
  email: null,
  first_name: null,
  last_name: null,
  name: null,
  enabled: null,
  states: null,
  groups: null,
  main_group: null,
  last_visit: null,
  login_count: null
)
```

