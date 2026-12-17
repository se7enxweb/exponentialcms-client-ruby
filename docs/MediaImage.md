# ExponentialCMS::MediaImage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **attribute** | **String** |  |  |
| **alternative_text** | **String** |  |  |
| **original** | [**MediaVariation**](MediaVariation.md) |  |  |
| **variations** | [**Array&lt;MediaVariation&gt;**](MediaVariation.md) |  |  |
| **srcset** | **String** | The variations as an HTML srcset with width descriptors, narrowest first. |  |
| **focal_point** | [**MediaFocalPoint**](MediaFocalPoint.md) |  |  |
| **crop** | [**MediaCrop**](MediaCrop.md) |  |  |
| **formats** | **Array&lt;String&gt;** | Formats negotiated on these addresses (Accept). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MediaImage.new(
  content_id: null,
  attribute: null,
  alternative_text: null,
  original: null,
  variations: null,
  srcset: null,
  focal_point: null,
  crop: null,
  formats: null
)
```

