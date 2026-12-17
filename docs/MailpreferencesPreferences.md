# ExponentialCMS::MailpreferencesPreferences

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **email** | **String** | The address, masked. |  |
| **account** | **Boolean** | The address belongs to a user account. |  |
| **master** | **Boolean** | Optional mail at all. |  |
| **suppressed** | **Boolean** | The address is on the suppression list: no optional mail. |  |
| **categories** | [**Array&lt;MailpreferencesCategory&gt;**](MailpreferencesCategory.md) |  |  |
| **changes** | **Object** | After a change: category &#x3D;&gt; on, off or pending_confirmation. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MailpreferencesPreferences.new(
  email: null,
  account: null,
  master: null,
  suppressed: null,
  categories: null,
  changes: null
)
```

