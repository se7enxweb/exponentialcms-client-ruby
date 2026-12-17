# ExponentialCMS::ObjectsDraftRelations

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **changed** | **Array&lt;Integer&gt;** | The ids added or removed. |  |
| **skipped** | **Array&lt;Integer&gt;** | Ids left as they were: the object itself, a relation the draft has already (add), or one it does not have (remove). |  |
| **items** | [**Array&lt;ObjectsRelation&gt;**](ObjectsRelation.md) | The draft&#39;s relations after the change (out), those the requester may read. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ObjectsDraftRelations.new(
  content_object_id: null,
  version: null,
  changed: null,
  skipped: null,
  items: null
)
```

