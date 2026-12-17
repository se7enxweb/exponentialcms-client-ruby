# ExponentialCMS::EditorialCapabilities

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mutations_enabled** | **Boolean** | graphql.ini MutationsEnabled. |  |
| **draft_editing** | **Boolean** | graphql.ini DraftEditing. |  |
| **edit_locks** | **Boolean** | content.ini [EditLockSettings] Enabled. |  |
| **max_upload_size** | **Integer** | Bytes (graphql.ini MaxUploadSize). |  |
| **languages** | **Array&lt;String&gt;** | SiteLanguageList, by priority. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialCapabilities.new(
  mutations_enabled: null,
  draft_editing: null,
  edit_locks: null,
  max_upload_size: null,
  languages: null
)
```

