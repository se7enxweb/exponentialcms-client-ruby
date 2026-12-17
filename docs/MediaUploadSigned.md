# ExponentialCMS::MediaUploadSigned

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **upload** | [**MediaUpload**](MediaUpload.md) |  |  |
| **url** | **String** | Send the file as the body of a PUT to this address, without a key, before upload.expires. |  |
| **method** | **String** |  |  |
| **headers** | **Hash&lt;String, String&gt;** | The headers to send with the file. |  |
| **max_bytes** | **Integer** | The most bytes the address takes. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MediaUploadSigned.new(
  upload: null,
  url: null,
  method: null,
  headers: null,
  max_bytes: null
)
```

