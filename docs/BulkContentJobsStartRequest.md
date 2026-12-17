# ExponentialCMS::BulkContentJobsStartRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | A type of bulkContentJobTypes. |  |
| **params** | **Object** | The parameters of the type (bulkContentJobTypes). |  |
| **dry_run** | **Boolean** |  | [optional][default to false] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::BulkContentJobsStartRequest.new(
  type: null,
  params: null,
  dry_run: null
)
```

