# ExponentialCMS::MediaUploadSignRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **version** | **Integer** | A draft of the requester (editorialDraftsCreate). |  |
| **attribute** | **String** | An image, file or media field. |  |
| **language** | **String** | Default: the draft&#39;s initial language. | [optional] |
| **name** | **String** | The file name (no path is kept). |  |
| **type** | **String** |  | [optional] |
| **size** | **Integer** | The size of the file in bytes: the address takes no more. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MediaUploadSignRequest.new(
  content_id: null,
  version: null,
  attribute: null,
  language: null,
  name: null,
  type: null,
  size: null
)
```

