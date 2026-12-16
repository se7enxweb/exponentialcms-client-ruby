# ExponentialCMS::RichTextLink

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url_id** | **Integer** | The url_id of the link: an entry of the table of external addresses. |  |
| **url** | **String** | The external address as stored, as data: http, https, mailto, tel or relative; null for any other scheme and for //host. Link with href. |  |
| **node_id** | **Integer** | The node the link names (node_id), or the node of the content the reader may read. |  |
| **content_object_id** | **Integer** | The content object the link names (object_id), or the one of the node the reader may read. |  |
| **node_remote_id** | **String** | The remote id of the node (as stored, or of the node the reader may read). |  |
| **object_remote_id** | **String** | The remote id of the content object (as stored, or of the content the reader may read). |  |
| **href** | **String** | The address the site links to; null when the reader may not read the content, it does not exist, or the address is unsafe. |  |
| **anchor** | **String** | The anchor of the link (anchor_name), already added to href after a #. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::RichTextLink.new(
  url_id: null,
  url: null,
  node_id: null,
  content_object_id: null,
  node_remote_id: null,
  object_remote_id: null,
  href: null,
  anchor: null
)
```

