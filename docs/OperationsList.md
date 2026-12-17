# ExponentialCMS::OperationsList

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **hash** | **String** | The hash of the operations this request sees. |  |
| **sets** | [**Array&lt;OperationsSet&gt;**](OperationsSet.md) |  |  |
| **operations** | [**Array&lt;OperationsOperation&gt;**](OperationsOperation.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::OperationsList.new(
  hash: null,
  sets: null,
  operations: null
)
```

