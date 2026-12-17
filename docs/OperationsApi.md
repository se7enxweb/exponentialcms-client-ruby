# ExponentialCMS::OperationsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**operations_get**](OperationsApi.md#operations_get) | **GET** /operations/{id} | One operation this request may call, with its input and output schema. |
| [**operations_list**](OperationsApi.md#operations_list) | **GET** /operations | The sets and operations of the contract this request may call. |


## operations_get

> <OperationsDetail> operations_get(id, opts)

One operation this request may call, with its input and output schema.

Optional: part of the feature set operations; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::OperationsApi.new
id = 'id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One operation this request may call, with its input and output schema.
  result = api_instance.operations_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling OperationsApi->operations_get: #{e}"
end
```

#### Using the operations_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OperationsDetail>, Integer, Hash)> operations_get_with_http_info(id, opts)

```ruby
begin
  # One operation this request may call, with its input and output schema.
  data, status_code, headers = api_instance.operations_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OperationsDetail>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling OperationsApi->operations_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**OperationsDetail**](OperationsDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## operations_list

> <OperationsList> operations_list(opts)

The sets and operations of the contract this request may call.

Optional: part of the feature set operations; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::OperationsApi.new
opts = {
  set: 'set_example', # String | Only the operations of this set.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The sets and operations of the contract this request may call.
  result = api_instance.operations_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling OperationsApi->operations_list: #{e}"
end
```

#### Using the operations_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OperationsList>, Integer, Hash)> operations_list_with_http_info(opts)

```ruby
begin
  # The sets and operations of the contract this request may call.
  data, status_code, headers = api_instance.operations_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OperationsList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling OperationsApi->operations_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **set** | **String** | Only the operations of this set. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**OperationsList**](OperationsList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

