# ExponentialCMS::MigrationRun

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **state** | **String** |  |  |
| **started_at** | **String** |  |  |
| **finished_at** | **String** |  |  |
| **run_by** | **String** | Who ran it: cli or web, and the system user. |  |
| **environment** | **String** |  |  |
| **caption_before** | **String** | The caption taken before the run. |  |
| **caption_after** | **String** |  |  |
| **commit_id** | **String** |  |  |
| **tag_name** | **String** |  |  |
| **push_state** | **String** |  |  |
| **message** | **String** |  |  |
| **migrations** | [**Array&lt;MigrationRunEntry&gt;**](MigrationRunEntry.md) | The migrations the run wrote (only when one run is asked for: migrationRun). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MigrationRun.new(
  id: null,
  state: null,
  started_at: null,
  finished_at: null,
  run_by: null,
  environment: null,
  caption_before: null,
  caption_after: null,
  commit_id: null,
  tag_name: null,
  push_state: null,
  message: null,
  migrations: null
)
```

