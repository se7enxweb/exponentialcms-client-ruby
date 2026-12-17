# ExponentialCMS::WebhooksCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **url** | **String** | http:// or https:// with a host, no user or password. |  |
| **events** | **Array&lt;String&gt;** | The events it wants (webhooks.eventKinds); none: every content event. | [optional] |
| **site_accesses** | **Array&lt;String&gt;** | Only events of these siteaccesses; none: all. | [optional] |
| **classes** | **Array&lt;String&gt;** | Only events of these class identifiers; none: all but the excluded ones. | [optional] |
| **subtrees** | **Array&lt;Integer&gt;** | Only events below these node ids. | [optional] |
| **delivery** | **String** |  | [optional] |
| **enabled** | **Boolean** |  | [optional] |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksCreateRequest.new(
  name: null,
  url: null,
  events: null,
  site_accesses: null,
  classes: null,
  subtrees: null,
  delivery: null,
  enabled: null
)
```

