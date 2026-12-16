# ExponentialCMS::ContentBase

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** | The content object id. |  |
| **remote_id** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **class_name** | **String** |  |  |
| **name** | **String** | The name, in the translation read. |  |
| **language** | **String** | The translation the fields are read in (eng-GB). |  |
| **languages** | **Array&lt;String&gt;** |  |  |
| **main_language** | **String** |  |  |
| **published** | **Time** |  |  |
| **modified** | **Time** |  |  |
| **owner_id** | **Integer** |  |  |
| **section_id** | **Integer** |  |  |
| **main_location_id** | **Integer** |  |  |
| **url** | **String** | The address on the site, in this siteaccess. |  |
| **location** | [**Location**](Location.md) |  |  |
| **href** | **String** | This content in the API. |  |
| **fields** | **Hash&lt;String, Object&gt;** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ContentBase.new(
  id: null,
  remote_id: null,
  class_identifier: null,
  class_name: null,
  name: null,
  language: null,
  languages: null,
  main_language: null,
  published: null,
  modified: null,
  owner_id: null,
  section_id: null,
  main_location_id: null,
  url: null,
  location: null,
  href: null,
  fields: null
)
```

