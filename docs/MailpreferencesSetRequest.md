# ExponentialCMS::MailpreferencesSetRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **token** | **String** | The token of a link from a mail, for a person who is not signed in. | [optional] |
| **master** | **Boolean** | Optional mail at all (the categories keep their state). | [optional] |
| **categories** | **Object** | Category identifier &#x3D;&gt; true (on) or false (off). | [optional] |
| **frequencies** | **Object** | Category identifier &#x3D;&gt; immediate, daily or weekly. | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MailpreferencesSetRequest.new(
  token: null,
  master: null,
  categories: null,
  frequencies: null
)
```

