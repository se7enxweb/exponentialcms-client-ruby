# ExponentialCMS::AccessNode

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **read** | **Boolean** |  |  |
| **edit** | **Boolean** |  |  |
| **remove** | **Boolean** |  |  |
| **hide** | **Boolean** |  |  |
| **move** | **Boolean** | Move it away (where to is checked per target). |  |
| **add_location** | **Boolean** |  |  |
| **remove_location** | **Boolean** |  |  |
| **create** | **Boolean** | Create something below it. |  |
| **create_classes** | **Array&lt;String&gt;** | The classes the requester may create below it (identifiers). |  |
| **edit_languages** | **Array&lt;String&gt;** | The languages of the content the requester may edit (locales). |  |
| **create_languages** | **Array&lt;String&gt;** | The languages the requester may add a translation in. |  |
| **diff** | **Boolean** | Compare its versions. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccessNode.new(
  node_id: null,
  read: null,
  edit: null,
  remove: null,
  hide: null,
  move: null,
  add_location: null,
  remove_location: null,
  create: null,
  create_classes: null,
  edit_languages: null,
  create_languages: null,
  diff: null
)
```

