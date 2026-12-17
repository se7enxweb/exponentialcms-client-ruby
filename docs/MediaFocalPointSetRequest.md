# ExponentialCMS::MediaFocalPointSetRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **version** | **Integer** | A draft (editorialDraftsCreate); publishing it publishes the focal point. |  |
| **language** | **String** | Default: the draft&#39;s initial language. | [optional] |
| **focal_point** | [**MediaFocalPoint**](MediaFocalPoint.md) |  |  |
| **crop** | [**MediaCrop**](MediaCrop.md) |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MediaFocalPointSetRequest.new(
  version: null,
  language: null,
  focal_point: null,
  crop: null
)
```

