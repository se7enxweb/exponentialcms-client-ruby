# ExponentialCMS::AnalyticsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**analytics_popular**](AnalyticsApi.md#analytics_popular) | **GET** /analytics/popular | The most viewed locations of a subtree that the requester may read. |
| [**analytics_publishing**](AnalyticsApi.md#analytics_publishing) | **GET** /analytics/publishing | Content published per day and class over a period (up to 366 days). |
| [**analytics_views**](AnalyticsApi.md#analytics_views) | **GET** /analytics/views/{nodeId} | The view count of a location. |


## analytics_popular

> <AnalyticsPopular> analytics_popular(opts)

The most viewed locations of a subtree that the requester may read.

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AnalyticsApi.new
opts = {
  subtree: 56, # Integer | 
  classes: ['inner_example'], # Array<String> | 
  limit: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The most viewed locations of a subtree that the requester may read.
  result = api_instance.analytics_popular(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_popular: #{e}"
end
```

#### Using the analytics_popular_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AnalyticsPopular>, Integer, Hash)> analytics_popular_with_http_info(opts)

```ruby
begin
  # The most viewed locations of a subtree that the requester may read.
  data, status_code, headers = api_instance.analytics_popular_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AnalyticsPopular>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_popular_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subtree** | **Integer** |  | [optional][default to 2] |
| **classes** | [**Array&lt;String&gt;**](String.md) |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 10] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AnalyticsPopular**](AnalyticsPopular.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## analytics_publishing

> <AnalyticsPublishing> analytics_publishing(from, to, opts)

Content published per day and class over a period (up to 366 days).

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AnalyticsApi.new
from = 'from_example' # String | 
to = 'to_example' # String | 
opts = {
  classes: ['inner_example'], # Array<String> | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Content published per day and class over a period (up to 366 days).
  result = api_instance.analytics_publishing(from, to, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_publishing: #{e}"
end
```

#### Using the analytics_publishing_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AnalyticsPublishing>, Integer, Hash)> analytics_publishing_with_http_info(from, to, opts)

```ruby
begin
  # Content published per day and class over a period (up to 366 days).
  data, status_code, headers = api_instance.analytics_publishing_with_http_info(from, to, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AnalyticsPublishing>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_publishing_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** |  |  |
| **to** | **String** |  |  |
| **classes** | [**Array&lt;String&gt;**](String.md) |  | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AnalyticsPublishing**](AnalyticsPublishing.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## analytics_views

> <AnalyticsViewCount> analytics_views(node_id, opts)

The view count of a location.

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AnalyticsApi.new
node_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The view count of a location.
  result = api_instance.analytics_views(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_views: #{e}"
end
```

#### Using the analytics_views_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AnalyticsViewCount>, Integer, Hash)> analytics_views_with_http_info(node_id, opts)

```ruby
begin
  # The view count of a location.
  data, status_code, headers = api_instance.analytics_views_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AnalyticsViewCount>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_views_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AnalyticsViewCount**](AnalyticsViewCount.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

