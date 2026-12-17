# ExponentialCMS::NavigationMenuItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **url** | **String** | The address of the node in this siteaccess, from the root (\&quot;/\&quot; for the root). |  |
| **class_identifier** | **String** |  |  |
| **has_children** | **Boolean** | It has menu children, also below the depth asked for. |  |
| **children** | [**Array&lt;NavigationMenuItem&gt;**](NavigationMenuItem.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::NavigationMenuItem.new(
  node_id: null,
  name: null,
  url: null,
  class_identifier: null,
  has_children: null,
  children: null
)
```

