# ExponentialCMS::WorkflowsSummary

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **total** | **Integer** |  |  |
| **waiting** | **Integer** |  |  |
| **cron** | **Integer** |  |  |
| **person** | **Integer** |  |  |
| **parent** | **Integer** |  |  |
| **stopped** | **Integer** |  |  |
| **failed** | **Integer** |  |  |
| **oldest_waiting** | **Time** |  |  |
| **stuck** | **Boolean** | The oldest waiting process waits longer than a day. |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::WorkflowsSummary.new(
  total: null,
  waiting: null,
  cron: null,
  person: null,
  parent: null,
  stopped: null,
  failed: null,
  oldest_waiting: null,
  stuck: null
)
```

