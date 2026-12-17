# ExponentialCMS::EventsEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **position** | **String** | The cursor after this event. |  |
| **id** | **String** |  |  |
| **event** | **String** |  |  |
| **time** | **String** |  |  |
| **content_object_id** | **Integer** |  |  |
| **remote_id** | **String** |  |  |
| **version** | **Integer** |  |  |
| **class_identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **language** | **String** |  |  |
| **languages** | **Array&lt;String&gt;** |  |  |
| **node_ids** | **Array&lt;Integer&gt;** |  |  |
| **main_node_id** | **Integer** |  |  |
| **parent_node_ids** | **Array&lt;Integer&gt;** |  |  |
| **old_parent_node_id** | **Integer** |  |  |
| **new_parent_node_id** | **Integer** |  |  |
| **mutation** | **String** |  |  |
| **migration** | **String** | The migration that made the change. |  |
| **object_ids** | **Array&lt;Integer&gt;** | The objects of a migration&#39;s summary event. |  |
| **purge_tags** | **Array&lt;String&gt;** | The cache tags the event may have made stale. |  |
| **data** | **Object** | The declared fields of an event of a package kind, or of a cache clear. | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EventsEvent.new(
  position: null,
  id: null,
  event: null,
  time: null,
  content_object_id: null,
  remote_id: null,
  version: null,
  class_identifier: null,
  name: null,
  language: null,
  languages: null,
  node_ids: null,
  main_node_id: null,
  parent_node_ids: null,
  old_parent_node_id: null,
  new_parent_node_id: null,
  mutation: null,
  migration: null,
  object_ids: null,
  purge_tags: null,
  data: null
)
```

