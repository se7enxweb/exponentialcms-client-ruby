# ExponentialCMS::EditorialFormPage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **locked** | **Boolean** | Another user holds the edit lock (content.ini [EditLockSettings]): the page shows the lock instead of the form, so a client leaves it to the PHP design. |  |
| **blocks** | [**Array&lt;EditorialFormPageBlocksInner&gt;**](EditorialFormPageBlocksInner.md) |  |  |
| **stylesheet_files** | **Array&lt;String&gt;** | The design stylesheets the blocks require, in order. |  |
| **script_files** | **Array&lt;String&gt;** | The design scripts the blocks require, in order. |  |
| **stylesheets** | **Array&lt;String&gt;** | stylesheetFiles packed: the addresses to link. |  |
| **scripts** | **Array&lt;String&gt;** | scriptFiles packed: the addresses to load. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::EditorialFormPage.new(
  locked: null,
  blocks: null,
  stylesheet_files: null,
  script_files: null,
  stylesheets: null,
  scripts: null
)
```

