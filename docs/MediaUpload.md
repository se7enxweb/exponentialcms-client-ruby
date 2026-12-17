# ExponentialCMS::MediaUpload

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **upload_id** | **String** |  |  |
| **state** | **String** |  |  |
| **content_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **attribute** | **String** |  |  |
| **language** | **String** |  |  |
| **name** | **String** | The file name, without a path. |  |
| **type** | **String** | The MIME type the client named. |  |
| **size** | **Integer** | The most bytes the upload was signed for. |  |
| **bytes** | **Integer** | The bytes received; null before. |  |
| **sha256** | **String** |  |  |
| **reason** | **String** | Why the file was refused (UploadCheckList[], MaxUploadSize). |  |
| **expires** | **String** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MediaUpload.new(
  upload_id: null,
  state: null,
  content_id: null,
  version: null,
  attribute: null,
  language: null,
  name: null,
  type: null,
  size: null,
  bytes: null,
  sha256: null,
  reason: null,
  expires: null
)
```

