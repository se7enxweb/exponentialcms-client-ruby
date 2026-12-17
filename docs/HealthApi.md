# ExponentialCMS::HealthApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**health_live**](HealthApi.md#health_live) | **GET** /health/live | Whether the site answers at all (no database). |
| [**health_ready**](HealthApi.md#health_ready) | **GET** /health/ready | Whether the site can serve: database, var, cache and storage. |
| [**health_status**](HealthApi.md#health_status) | **GET** /health/status | Versions, contract hashes, extensions, job queue, webhooks and search engine. |


## health_live

> <HealthLive> health_live(opts)

Whether the site answers at all (no database).

Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::HealthApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Whether the site answers at all (no database).
  result = api_instance.health_live(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling HealthApi->health_live: #{e}"
end
```

#### Using the health_live_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HealthLive>, Integer, Hash)> health_live_with_http_info(opts)

```ruby
begin
  # Whether the site answers at all (no database).
  data, status_code, headers = api_instance.health_live_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HealthLive>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling HealthApi->health_live_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**HealthLive**](HealthLive.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## health_ready

> <HealthReady> health_ready(opts)

Whether the site can serve: database, var, cache and storage.

Answers 503 (unavailable) when a check fails. The checks are listed by name for users with setup/system_info only. Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::HealthApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Whether the site can serve: database, var, cache and storage.
  result = api_instance.health_ready(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling HealthApi->health_ready: #{e}"
end
```

#### Using the health_ready_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HealthReady>, Integer, Hash)> health_ready_with_http_info(opts)

```ruby
begin
  # Whether the site can serve: database, var, cache and storage.
  data, status_code, headers = api_instance.health_ready_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HealthReady>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling HealthApi->health_ready_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**HealthReady**](HealthReady.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## health_status

> <HealthStatus> health_status(opts)

Versions, contract hashes, extensions, job queue, webhooks and search engine.

Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::HealthApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Versions, contract hashes, extensions, job queue, webhooks and search engine.
  result = api_instance.health_status(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling HealthApi->health_status: #{e}"
end
```

#### Using the health_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HealthStatus>, Integer, Hash)> health_status_with_http_info(opts)

```ruby
begin
  # Versions, contract hashes, extensions, job queue, webhooks and search engine.
  data, status_code, headers = api_instance.health_status_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HealthStatus>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling HealthApi->health_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**HealthStatus**](HealthStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

