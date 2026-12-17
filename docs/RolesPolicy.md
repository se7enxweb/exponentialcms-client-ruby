# ExponentialCMS::RolesPolicy

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **_module** | **String** | * for every module. |  |
| **function** | **String** | * for every function. |  |
| **limitations** | [**Array&lt;RolesLimitation&gt;**](RolesLimitation.md) | Empty: no limitation. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::RolesPolicy.new(
  id: null,
  _module: null,
  function: null,
  limitations: null
)
```

