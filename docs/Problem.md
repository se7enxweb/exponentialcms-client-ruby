# ExponentialCMS::Problem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **title** | **String** |  |  |
| **status** | **Integer** |  |  |
| **detail** | **String** |  | [optional] |
| **code** | **String** |  |  |
| **request_id** | **String** |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::Problem.new(
  type: null,
  title: null,
  status: null,
  detail: null,
  code: null,
  request_id: null
)
```

