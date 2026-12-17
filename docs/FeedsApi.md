# ExponentialCMS::FeedsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**feeds_items**](FeedsApi.md#feeds_items) | **GET** /feeds/feeds/{name} | One feed as JSON Feed 1.1, the same items as its public address. |
| [**feeds_list**](FeedsApi.md#feeds_list) | **GET** /feeds/feeds | The active feeds with their public address. |


## feeds_items

> <FeedsJsonFeed> feeds_items(name, opts)

One feed as JSON Feed 1.1, the same items as its public address.

Optional: part of the feature set feeds; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::FeedsApi.new
name = 'name_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One feed as JSON Feed 1.1, the same items as its public address.
  result = api_instance.feeds_items(name, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FeedsApi->feeds_items: #{e}"
end
```

#### Using the feeds_items_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<FeedsJsonFeed>, Integer, Hash)> feeds_items_with_http_info(name, opts)

```ruby
begin
  # One feed as JSON Feed 1.1, the same items as its public address.
  data, status_code, headers = api_instance.feeds_items_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <FeedsJsonFeed>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FeedsApi->feeds_items_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**FeedsJsonFeed**](FeedsJsonFeed.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## feeds_list

> <FeedsFeeds> feeds_list(opts)

The active feeds with their public address.

Optional: part of the feature set feeds; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::FeedsApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The active feeds with their public address.
  result = api_instance.feeds_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FeedsApi->feeds_list: #{e}"
end
```

#### Using the feeds_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<FeedsFeeds>, Integer, Hash)> feeds_list_with_http_info(opts)

```ruby
begin
  # The active feeds with their public address.
  data, status_code, headers = api_instance.feeds_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <FeedsFeeds>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FeedsApi->feeds_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**FeedsFeeds**](FeedsFeeds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

