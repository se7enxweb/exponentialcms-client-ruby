# ExponentialCMS::BulkContentJob

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **type** | **String** |  |  |
| **state** | **String** |  |  |
| **description** | **String** |  |  |
| **mine** | **Boolean** |  |  |
| **user_id** | **Integer** |  |  |
| **created** | **String** | ISO 8601. |  |
| **started** | **String** |  |  |
| **finished** | **String** |  |  |
| **progress** | [**BulkContentJobProgress**](BulkContentJobProgress.md) |  |  |
| **error** | **String** |  |  |
| **params** | **Object** | Free form: the parameters or result of the job type. |  |
| **result** | **Object** | Free form: the parameters or result of the job type. |  |
| **cancel_requested** | **Boolean** |  |  |
| **can_cancel** | **Boolean** |  |  |
| **can_resume** | **Boolean** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::BulkContentJob.new(
  id: null,
  type: null,
  state: null,
  description: null,
  mine: null,
  user_id: null,
  created: null,
  started: null,
  finished: null,
  progress: null,
  error: null,
  params: null,
  result: null,
  cancel_requested: null,
  can_cancel: null,
  can_resume: null
)
```

