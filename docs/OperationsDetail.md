# ExponentialCMS::OperationsDetail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **operation** | [**OperationsOperation**](OperationsOperation.md) |  |  |
| **input_schema** | **String** | The JSON Schema of the input, as JSON. |  |
| **output_schema** | **String** | The JSON Schema of the answer, as JSON. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::OperationsDetail.new(
  operation: null,
  input_schema: null,
  output_schema: null
)
```

