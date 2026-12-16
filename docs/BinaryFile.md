# ExponentialCMS::BinaryFile

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file_name** | **String** |  |  |
| **mime_type** | **String** |  |  |
| **size** | **Integer** |  |  |
| **url** | **String** |  |  |
| **stored_name** | **String** | The name of the file in the storage. |  |
| **path** | **String** | The file in the storage, as a design links it (/var/site/storage/original/image/&lt;name&gt;). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::BinaryFile.new(
  file_name: null,
  mime_type: null,
  size: null,
  url: null,
  stored_name: null,
  path: null
)
```

