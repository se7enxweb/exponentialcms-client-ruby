# ExponentialCMS::RichTextCustomTag

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The name as stored (an alias for an old tag id). |  |
| **tag** | **String** | The tag the name stands for; null for a tag the site does not define. |  |
| **library** | **Boolean** |  |  |
| **inline** | **Boolean** |  |  |
| **attributes** | [**Array&lt;RichTextCustomTagAttribute&gt;**](RichTextCustomTagAttribute.md) |  |  |
| **errors** | **Array&lt;String&gt;** |  |  |
| **text** | **String** |  |  |
| **children** | [**Array&lt;RichTextCustomTag&gt;**](RichTextCustomTag.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::RichTextCustomTag.new(
  name: null,
  tag: null,
  library: null,
  inline: null,
  attributes: null,
  errors: null,
  text: null,
  children: null
)
```

