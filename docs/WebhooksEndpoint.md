# ExponentialCMS::WebhooksEndpoint

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **url** | **String** | Scheme, host and path; the query and user part are not shown. |  |
| **events** | **Array&lt;String&gt;** |  |  |
| **site_accesses** | **Array&lt;String&gt;** |  |  |
| **classes** | **Array&lt;String&gt;** |  |  |
| **subtrees** | **Array&lt;Integer&gt;** |  |  |
| **payload** | **String** |  |  |
| **delivery** | **String** |  |  |
| **enabled** | **Boolean** |  |  |
| **secret_set** | **Boolean** | The signing secret is stored (Setup &gt; Secrets); never the secret. |  |
| **problem** | **String** | Why the end point gets nothing; null when it works. |  |
| **warnings** | **Array&lt;String&gt;** |  |  |
| **waiting** | **Integer** |  |  |
| **failed** | **Integer** |  |  |
| **last_result** | **String** |  |  |
| **last_time** | **String** |  |  |
| **source** | **String** | ini: set in graphql.ini; table: kept in the database (exp_webhook_endpoint). |  |
| **read_only** | **Boolean** | An end point of graphql.ini: webhooks.update and webhooks.delete refuse it (ini_endpoint); exp:graphql:webhooks --import moves it into the table. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WebhooksEndpoint.new(
  name: null,
  url: null,
  events: null,
  site_accesses: null,
  classes: null,
  subtrees: null,
  payload: null,
  delivery: null,
  enabled: null,
  secret_set: null,
  problem: null,
  warnings: null,
  waiting: null,
  failed: null,
  last_result: null,
  last_time: null,
  source: null,
  read_only: null
)
```

