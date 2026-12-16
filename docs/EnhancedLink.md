# ExponentialCMS::EnhancedLink

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | internal or external. |  |
| **url** | **String** | The address: of the content in this siteaccess, or the external one. |  |
| **label** | **String** |  |  |
| **target** | **String** |  |  |
| **suffix** | **String** |  |  |
| **rel** | **String** |  |  |
| **reference** | **String** | The reference as stored: the content id of an internal link (content imported from another installation may keep that installation&#39;s id), the address of an external one. |  |
| **content** | [**ContentReference**](ContentReference.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EnhancedLink.new(
  type: null,
  url: null,
  label: null,
  target: null,
  suffix: null,
  rel: null,
  reference: null,
  content: null
)
```

