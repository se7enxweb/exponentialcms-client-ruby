# ExponentialCMS::FormsDefinition

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **content_object_id** | **Integer** |  |  |
| **name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **collector_type** | **String** | collect.ini: feedback, poll, form ... |  |
| **anonymous** | **Boolean** | Anonymous users may submit it. |  |
| **handling** | **String** | unique: one submission per user; overwrite: a new one replaces it. |  |
| **api_submittable** | **Boolean** | false: a required field of the form is hidden by graphql.ini (HiddenFieldList[], HiddenDatatypeList[]), so the API cannot submit it; formsSubmit answers 409 not_api_submittable. |  |
| **fields** | [**Array&lt;FormsField&gt;**](FormsField.md) |  |  |
| **schema** | **Object** | The JSON Schema (draft 2020-12) of the values of a submission. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::FormsDefinition.new(
  node_id: null,
  content_object_id: null,
  name: null,
  class_identifier: null,
  collector_type: null,
  anonymous: null,
  handling: null,
  api_submittable: null,
  fields: null,
  schema: null
)
```

