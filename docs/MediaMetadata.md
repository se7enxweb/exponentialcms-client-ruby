# ExponentialCMS::MediaMetadata

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **attribute** | **String** |  |  |
| **datatype** | **String** |  |  |
| **file_name** | **String** |  |  |
| **mime_type** | **String** |  |  |
| **size** | **Integer** | Bytes. |  |
| **width** | **Integer** |  |  |
| **height** | **Integer** |  |  |
| **page_count** | **Integer** | Pages of a PDF; null otherwise or when unknown. |  |
| **exif** | [**Array&lt;MediaExifEntry&gt;**](MediaExifEntry.md) | A fixed subset of EXIF (camera, exposure, date); never a position or serial number. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MediaMetadata.new(
  content_id: null,
  attribute: null,
  datatype: null,
  file_name: null,
  mime_type: null,
  size: null,
  width: null,
  height: null,
  page_count: null,
  exif: null
)
```

