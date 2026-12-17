# ExponentialCMS::BulkContentJobStart

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dry_run** | **Boolean** |  |  |
| **plan** | [**BulkContentJobPlan**](BulkContentJobPlan.md) |  |  |
| **job** | [**BulkContentJob**](BulkContentJob.md) |  |  |
| **spawned** | **Boolean** | The worker was started; otherwise the cronjob starts it. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::BulkContentJobStart.new(
  dry_run: null,
  plan: null,
  job: null,
  spawned: null
)
```

