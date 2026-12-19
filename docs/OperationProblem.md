# ExponentialCMS::OperationProblem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **title** | **String** |  |  |
| **status** | **Integer** |  |  |
| **detail** | **String** |  | [optional] |
| **code** | **String** |  |  |
| **request_id** | **String** |  | [optional] |
| **errors** | [**Array&lt;OperationProblemErrorsInner&gt;**](OperationProblemErrorsInner.md) | With code invalid (and some others): what failed, as sentences or as field and message. | [optional] |
| **current_version** | **Integer** | With code conflict of a publish with expectedVersion: the version published now. | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::OperationProblem.new(
  type: null,
  title: null,
  status: null,
  detail: null,
  code: null,
  request_id: null,
  errors: null,
  current_version: null
)
```

