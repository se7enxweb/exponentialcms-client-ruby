# ExponentialCMS::EditorialContentCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **parent_node_id** | **Integer** |  |  |
| **class_identifier** | **String** |  |  |
| **fields** | [**Array&lt;EditorialField&gt;**](EditorialField.md) |  |  |
| **language** | **String** |  | [optional] |
| **remote_id** | **String** |  | [optional] |
| **publish** | **Boolean** | true: publish through content/publish. | [optional][default to false] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialContentCreateRequest.new(
  parent_node_id: null,
  class_identifier: null,
  fields: null,
  language: null,
  remote_id: null,
  publish: null
)
```

