# ExponentialCMS::AccessResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **_module** | **String** |  |  |
| **function** | **String** |  |  |
| **access** | **String** | limited: by sections, subtrees, classes or the like, which are not answered. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccessResult.new(
  _module: null,
  function: null,
  access: null
)
```

