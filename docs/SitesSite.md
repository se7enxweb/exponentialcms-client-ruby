# ExponentialCMS::SitesSite

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **current** | **Boolean** | The siteaccess this request reached. |  |
| **public** | **Boolean** | Named in PublicSiteAccessList[]. |  |
| **locale** | **String** |  |  |
| **languages** | **Array&lt;String&gt;** | SiteLanguageList[] in fallback order. |  |
| **root_node_id** | **Integer** |  |  |
| **design** | **String** |  |  |
| **url** | **String** | The address of its start page, as siteaccess_url() gives it. |  |
| **require_login** | **Boolean** | Only signed-in users see it (an administration, an intranet). |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::SitesSite.new(
  name: null,
  current: null,
  public: null,
  locale: null,
  languages: null,
  root_node_id: null,
  design: null,
  url: null,
  require_login: null
)
```

