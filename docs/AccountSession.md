# ExponentialCMS::AccountSession

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **current** | **Boolean** | The session this request belongs to. |  |
| **label** | **String** |  |  |
| **browser** | **String** |  |  |
| **os** | **String** |  |  |
| **device** | **String** |  |  |
| **method** | **String** | How it signed in. |  |
| **siteaccess** | **String** |  |  |
| **ip** | **String** | The address as far as the site keeps it (shortened by default). |  |
| **country** | **String** |  |  |
| **created** | **String** | ISO 8601. |  |
| **last_active** | **String** | ISO 8601. |  |
| **remember** | **Boolean** | Kept by Remember me. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::AccountSession.new(
  id: null,
  current: null,
  label: null,
  browser: null,
  os: null,
  device: null,
  method: null,
  siteaccess: null,
  ip: null,
  country: null,
  created: null,
  last_active: null,
  remember: null
)
```

