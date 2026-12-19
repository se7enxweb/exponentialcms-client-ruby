# ExponentialCMS::AccessResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **_module** | **String** | The module asked for (content). |  |
| **function** | **String** | The function asked for (create). |  |
| **access** | **String** | yes: without limitations; limited: by sections, subtrees, classes or the like, which are not answered; no: not at all, also for a module or function that does not exist. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccessResult.new(
  _module: null,
  function: null,
  access: null
)
```

