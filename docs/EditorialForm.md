# ExponentialCMS::EditorialForm

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **language** | **String** |  |  |
| **language_name** | **String** | The language&#39;s international name, as the form&#39;s language line shows it. |  |
| **initial_language** | **String** |  |  |
| **object_name** | **String** |  |  |
| **class_identifier** | **String** |  |  |
| **class_name** | **String** |  |  |
| **class_description** | **String** |  |  |
| **categories** | [**EditorialFormCategories**](EditorialFormCategories.md) |  |  |
| **additional_templates** | **Array&lt;String&gt;** | content.ini [EditSettings] AdditionalTemplates: the templates the form includes before its fields. |  |
| **form_token** | **String** | The session&#39;s form token (ezxform_token), null without the form token extension. |  |
| **redirect_after** | **String** | The session&#39;s LastAccessesURI: where the kernel goes after publish or discard. |  |
| **fields** | [**Array&lt;EditorialFormField&gt;**](EditorialFormField.md) |  |  |
| **page** | [**EditorialFormPage**](EditorialFormPage.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialForm.new(
  content_object_id: null,
  version: null,
  language: null,
  language_name: null,
  initial_language: null,
  object_name: null,
  class_identifier: null,
  class_name: null,
  class_description: null,
  categories: null,
  additional_templates: null,
  form_token: null,
  redirect_after: null,
  fields: null,
  page: null
)
```

