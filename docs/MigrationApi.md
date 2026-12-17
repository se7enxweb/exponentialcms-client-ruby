# ExponentialCMS::MigrationApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**migration_run**](MigrationApi.md#migration_run) | **GET** /migration/runs/{id} | One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run). |
| [**migration_runs**](MigrationApi.md#migration_runs) | **GET** /migration/runs | The latest runs of migrations, newest first (policy migration/read). |
| [**migration_status**](MigrationApi.md#migration_status) | **GET** /migration/status | The state of the migrations of the installation (policy migration/read; null without it). |
| [**migrations**](MigrationApi.md#migrations) | **GET** /migration | The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read). |


## migration_run

> <MigrationRun> migration_run(id, opts)

One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MigrationApi.new
id = 'id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).
  result = api_instance.migration_run(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migration_run: #{e}"
end
```

#### Using the migration_run_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MigrationRun>, Integer, Hash)> migration_run_with_http_info(id, opts)

```ruby
begin
  # One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).
  data, status_code, headers = api_instance.migration_run_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MigrationRun>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migration_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**MigrationRun**](MigrationRun.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## migration_runs

> <Array<MigrationRun>> migration_runs(opts)

The latest runs of migrations, newest first (policy migration/read).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MigrationApi.new
opts = {
  limit: 56, # Integer | At most this many (1 to 100).
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The latest runs of migrations, newest first (policy migration/read).
  result = api_instance.migration_runs(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migration_runs: #{e}"
end
```

#### Using the migration_runs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<MigrationRun>>, Integer, Hash)> migration_runs_with_http_info(opts)

```ruby
begin
  # The latest runs of migrations, newest first (policy migration/read).
  data, status_code, headers = api_instance.migration_runs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<MigrationRun>>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migration_runs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** | At most this many (1 to 100). | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**Array&lt;MigrationRun&gt;**](MigrationRun.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## migration_status

> <MigrationStatus> migration_status(opts)

The state of the migrations of the installation (policy migration/read; null without it).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MigrationApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The state of the migrations of the installation (policy migration/read; null without it).
  result = api_instance.migration_status(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migration_status: #{e}"
end
```

#### Using the migration_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MigrationStatus>, Integer, Hash)> migration_status_with_http_info(opts)

```ruby
begin
  # The state of the migrations of the installation (policy migration/read; null without it).
  data, status_code, headers = api_instance.migration_status_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MigrationStatus>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migration_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**MigrationStatus**](MigrationStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## migrations

> <Array<Migration>> migrations(opts)

The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MigrationApi.new
opts = {
  state: 'state_example', # String | Only those in this state: done, pending, not-needed, failed, unknown.
  source: 'source_example', # String | Only those of this source: kernel, site, or an extension.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).
  result = api_instance.migrations(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migrations: #{e}"
end
```

#### Using the migrations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Array<Migration>>, Integer, Hash)> migrations_with_http_info(opts)

```ruby
begin
  # The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).
  data, status_code, headers = api_instance.migrations_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Array<Migration>>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MigrationApi->migrations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** | Only those in this state: done, pending, not-needed, failed, unknown. | [optional] |
| **source** | **String** | Only those of this source: kernel, site, or an extension. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**Array&lt;Migration&gt;**](Migration.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

