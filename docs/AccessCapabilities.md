# ExponentialCMS::AccessCapabilities

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **signed_in** | **Boolean** | The request runs as a signed-in user (false: the anonymous user). |  |
| **nodes** | [**Array&lt;AccessNode&gt;**](AccessNode.md) | One per distinct node id asked for, in the order of nodeIds. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccessCapabilities.new(
  signed_in: null,
  nodes: null
)
```

