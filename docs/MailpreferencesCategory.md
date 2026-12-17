# ExponentialCMS::MailpreferencesCategory

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** |  |  |
| **name** | **String** |  |  |
| **description** | **String** |  |  |
| **essential** | **Boolean** | Always on (security, orders ...). |  |
| **state** | **String** | pending: a double opt-in waits for its confirmation mail. |  |
| **frequency** | **String** |  |  |
| **frequencies** | **Array&lt;String&gt;** |  |  |
| **double_opt_in** | **Boolean** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MailpreferencesCategory.new(
  identifier: null,
  name: null,
  description: null,
  essential: null,
  state: null,
  frequency: null,
  frequencies: null,
  double_opt_in: null
)
```

