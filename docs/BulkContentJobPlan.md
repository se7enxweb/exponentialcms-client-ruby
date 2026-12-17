# ExponentialCMS::BulkContentJobPlan

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **description** | **String** |  |  |
| **nodes** | **Integer** | The nodes the operation touches. |  |
| **default_mode** | **String** | What the admin would do ([ContentJobSettings] SynchronousLimit); the API always runs a job. |  |
| **now_allowed** | **Boolean** |  |  |
| **locks** | [**Array&lt;BulkContentJobLock&gt;**](BulkContentJobLock.md) |  |  |
| **locked_by** | **String** | The job that holds one of the locks now: the job would be refused. |  |
| **params** | **Object** | Free form: the parameters or result of the job type. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::BulkContentJobPlan.new(
  type: null,
  description: null,
  nodes: null,
  default_mode: null,
  now_allowed: null,
  locks: null,
  locked_by: null,
  params: null
)
```

