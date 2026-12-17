# ExponentialCMS::MediaAliases

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **generation** | **String** |  |  |
| **negotiate** | **Boolean** | WebP/AVIF are answered on the same address by Accept. |  |
| **formats** | **Array&lt;String&gt;** | The formats the server can write here. |  |
| **aliases** | [**Array&lt;MediaAlias&gt;**](MediaAlias.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MediaAliases.new(
  generation: null,
  negotiate: null,
  formats: null,
  aliases: null
)
```

