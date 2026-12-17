# ExponentialCMS::ExportPdfStart

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dry_run** | **Boolean** |  |  |
| **plan** | [**ExportPdfPlan**](ExportPdfPlan.md) |  |  |
| **job** | [**ExportPdfJob**](ExportPdfJob.md) |  |  |
| **spawned** | **Boolean** | The worker was started; otherwise the cronjob starts it. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ExportPdfStart.new(
  dry_run: null,
  plan: null,
  job: null,
  spawned: null
)
```

