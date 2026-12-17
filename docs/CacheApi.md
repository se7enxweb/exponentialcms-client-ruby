# ExponentialCMS::CacheApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cache_purge**](CacheApi.md#cache_purge) | **POST** /cache/purge | Purges Exponential&#39;s HTTP caches by cache tags (or all); dryRun only reports what would be purged. |
| [**cache_status**](CacheApi.md#cache_status) | **GET** /cache/status | The role-aware HTTP cache (hits, misses, stores) and the API&#39;s response cache. |


## cache_purge

> <CachePurge> cache_purge(opts)

Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CacheApi.new
opts = {
  cache_purge_request: ExponentialCMS::CachePurgeRequest.new # CachePurgeRequest | 
}

begin
  # Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.
  result = api_instance.cache_purge(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CacheApi->cache_purge: #{e}"
end
```

#### Using the cache_purge_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CachePurge>, Integer, Hash)> cache_purge_with_http_info(opts)

```ruby
begin
  # Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.
  data, status_code, headers = api_instance.cache_purge_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CachePurge>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CacheApi->cache_purge_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cache_purge_request** | [**CachePurgeRequest**](CachePurgeRequest.md) |  | [optional] |

### Return type

[**CachePurge**](CachePurge.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## cache_status

> <CacheStatus> cache_status(opts)

The role-aware HTTP cache (hits, misses, stores) and the API's response cache.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CacheApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The role-aware HTTP cache (hits, misses, stores) and the API's response cache.
  result = api_instance.cache_status(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CacheApi->cache_status: #{e}"
end
```

#### Using the cache_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CacheStatus>, Integer, Hash)> cache_status_with_http_info(opts)

```ruby
begin
  # The role-aware HTTP cache (hits, misses, stores) and the API's response cache.
  data, status_code, headers = api_instance.cache_status_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CacheStatus>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CacheApi->cache_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CacheStatus**](CacheStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

