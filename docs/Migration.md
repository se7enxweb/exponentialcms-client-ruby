# ExponentialCMS::Migration

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **source** | **String** | kernel, site, or the extension it comes from. |  |
| **description** | **String** |  |  |
| **stage** | **String** |  |  |
| **file** | **String** | The file, relative to the root of the installation. |  |
| **state** | **String** | done, pending, not-needed, failed or unknown. |  |
| **detail** | **String** |  |  |
| **changed** | **Boolean** | The file changed after it was applied. |  |
| **run_id** | **String** | The run that recorded it last. |  |
| **finished_at** | **String** | When that run finished it (ISO 8601). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::Migration.new(
  id: null,
  source: null,
  description: null,
  stage: null,
  file: null,
  state: null,
  detail: null,
  changed: null,
  run_id: null,
  finished_at: null
)
```

