# ExponentialCMS::HealthStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  |  |
| **kernel** | **String** |  |  |
| **php** | **String** |  |  |
| **siteaccess** | **String** |  |  |
| **api** | [**HealthStatusApi**](HealthStatusApi.md) |  |  |
| **hashes** | [**HealthStatusHashes**](HealthStatusHashes.md) |  |  |
| **extensions** | [**Array&lt;HealthExtension&gt;**](HealthExtension.md) |  |  |
| **queue** | [**HealthStatusQueue**](HealthStatusQueue.md) |  |  |
| **webhooks** | [**Array&lt;HealthWebhook&gt;**](HealthWebhook.md) |  |  |
| **search** | [**HealthStatusSearch**](HealthStatusSearch.md) |  |  |
| **checks** | [**Array&lt;HealthCheck&gt;**](HealthCheck.md) |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::HealthStatus.new(
  status: null,
  kernel: null,
  php: null,
  siteaccess: null,
  api: null,
  hashes: null,
  extensions: null,
  queue: null,
  webhooks: null,
  search: null,
  checks: null
)
```

