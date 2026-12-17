# ExponentialCMS::ContentclassesClass

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **identifier** | **String** |  |  |
| **remote_id** | **String** |  |  |
| **name** | **String** |  |  |
| **names** | **Hash&lt;String, String&gt;** | Language code &#x3D;&gt; text; only the languages that have one. |  |
| **description** | **String** |  |  |
| **descriptions** | **Hash&lt;String, String&gt;** | Language code &#x3D;&gt; text; only the languages that have one. |  |
| **groups** | [**Array&lt;ContentclassesGroupRef&gt;**](ContentclassesGroupRef.md) |  |  |
| **container** | **Boolean** |  |  |
| **always_available** | **Boolean** |  |  |
| **initial_language** | **String** |  |  |
| **object_name_pattern** | **String** | As stored, e.g. &lt;short_title|title&gt;. |  |
| **url_alias_pattern** | **String** | As stored; empty: the object name pattern. |  |
| **sort_field** | **String** | The default sort of the children of a new node; null: a number this installation does not know. |  |
| **sort_order** | **String** |  |  |
| **object_count** | **Integer** |  |  |
| **in_api** | **Boolean** |  |  |
| **creator_id** | **Integer** |  |  |
| **modifier_id** | **Integer** |  |  |
| **created** | **Time** |  |  |
| **modified** | **Time** |  |  |
| **draft** | [**ContentclassesDraft**](ContentclassesDraft.md) |  |  |
| **attributes** | [**Array&lt;ContentclassesAttribute&gt;**](ContentclassesAttribute.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentclassesClass.new(
  id: null,
  identifier: null,
  remote_id: null,
  name: null,
  names: null,
  description: null,
  descriptions: null,
  groups: null,
  container: null,
  always_available: null,
  initial_language: null,
  object_name_pattern: null,
  url_alias_pattern: null,
  sort_field: null,
  sort_order: null,
  object_count: null,
  in_api: null,
  creator_id: null,
  modifier_id: null,
  created: null,
  modified: null,
  draft: null,
  attributes: null
)
```

