# ExponentialCMS::RichText

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **html** | **String** | Rendered HTML, as the site shows it. |  |
| **text** | **String** | Plain text. |  |
| **xml** | **String** | The stored XML. |  |
| **links** | [**Array&lt;RichTextLink&gt;**](RichTextLink.md) | Every link of the stored XML, in the order of the document, with the address the site links to (resolved with the reader&#39;s rights; at most 500 links are resolved, the others have href null). The same as RichText.links in GraphQL. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::RichText.new(
  html: null,
  text: null,
  xml: null,
  links: null
)
```

