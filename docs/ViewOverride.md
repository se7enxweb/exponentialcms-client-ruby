# ExponentialCMS::ViewOverride

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block** | **String** | The block of override.ini (full_frontpage). |  |
| **source** | **String** | The template it overrides (node/view/full.tpl). |  |
| **match_file** | **String** | MatchFile of the block, below override/templates (full/frontpage.tpl). |  |
| **file** | **String** | The file found, from the installation root; null when no design has it. |  |
| **design** | **String** | The design the file was found in (media, standard). |  |
| **conditions** | **Hash&lt;String, String&gt;** | The Match[] conditions of the block ({\&quot;class_identifier\&quot;:\&quot;frontpage\&quot;}). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::ViewOverride.new(
  block: null,
  source: null,
  match_file: null,
  file: null,
  design: null,
  conditions: null
)
```

