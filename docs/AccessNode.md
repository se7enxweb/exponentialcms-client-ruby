# ExponentialCMS::AccessNode

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** | The node asked for. |  |
| **read** | **Boolean** | Read it (content/read with its limitations). |  |
| **edit** | **Boolean** | Edit its content (content/edit). |  |
| **remove** | **Boolean** | Remove it (content/remove). |  |
| **hide** | **Boolean** | Hide and reveal it (content/hide). |  |
| **move** | **Boolean** | Move it away (content/move; where to is checked per target). |  |
| **add_location** | **Boolean** | Place its content at one more location. |  |
| **remove_location** | **Boolean** | Remove this location of its content. |  |
| **create** | **Boolean** | Create something below it: true exactly when createClasses is not empty. |  |
| **create_classes** | **Array&lt;String&gt;** | The identifiers of the classes the requester may create below it (content/create with its class and parent class limitations); empty when none. |  |
| **edit_languages** | **Array&lt;String&gt;** | The locales of the translations of its content the requester may edit (eng-GB ...). |  |
| **create_languages** | **Array&lt;String&gt;** | The locales the requester may add a translation of its content in. |  |
| **diff** | **Boolean** | Compare the versions of its content (content/diff). |  |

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

