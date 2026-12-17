# ExponentialCMS::MigrationStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pending** | **Integer** | Migrations that wait to be applied. |  |
| **failed** | **Integer** |  |  |
| **orphans** | **Integer** | Records whose migration file is gone. |  |
| **total** | **Integer** |  |  |
| **ready** | **Boolean** | The tables of the migrations exist. |  |
| **environment** | **String** |  |  |
| **engine** | **String** | The database engine: mysql, postgresql, sqlite, oracle, mongodb. |  |
| **lock** | **String** | Who holds the lock of the installation (empty: nobody). |  |
| **warnings** | **Array&lt;String&gt;** |  |  |
| **errors** | **Array&lt;String&gt;** |  |  |

## Example

```ruby
require 'exponentialcms-client'

instance = ExponentialCMS::MigrationStatus.new(
  pending: null,
  failed: null,
  orphans: null,
  total: null,
  ready: null,
  environment: null,
  engine: null,
  lock: null,
  warnings: null,
  errors: null
)
```

