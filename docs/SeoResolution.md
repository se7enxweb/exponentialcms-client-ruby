# ExponentialCMS::SeoResolution

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | The address asked for, normalized. |  |
| **kind** | **String** |  |  |
| **status** | **Integer** | The HTTP status the site answers: 200, 301, 302, 303, 307, 308, 403 or 404. |  |
| **location** | **String** | redirect: the target, an address of the site (leading slash) or a full URL. |  |
| **node_id** | **Integer** |  |  |
| **content_id** | **Integer** |  |  |
| **class_identifier** | **String** |  |  |
| **canonical** | **String** | content: the main address of the location (leading slash). |  |
| **kernel_error** | **Integer** | The kernel error the site shows for the address (eZError kernel numbers): 1 access denied (forbidden), 3 not available (no such location), 20 module not found (nothing at the address); null for every other answer. | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SeoResolution.new(
  path: null,
  kind: null,
  status: null,
  location: null,
  node_id: null,
  content_id: null,
  class_identifier: null,
  canonical: null,
  kernel_error: null
)
```

