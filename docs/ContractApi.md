# ExponentialCMS::ContractApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_open_api_document**](ContractApi.md#get_open_api_document) | **GET** /openapi.json | This document (also at /api/openapi.json). |
| [**get_version**](ContractApi.md#get_version) | **GET** /version | The API version, the kernel version and the schema hashes. |


## get_open_api_document

> Object get_open_api_document(opts)

This document (also at /api/openapi.json).

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContractApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # This document (also at /api/openapi.json).
  result = api_instance.get_open_api_document(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContractApi->get_open_api_document: #{e}"
end
```

#### Using the get_open_api_document_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_open_api_document_with_http_info(opts)

```ruby
begin
  # This document (also at /api/openapi.json).
  data, status_code, headers = api_instance.get_open_api_document_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContractApi->get_open_api_document_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

**Object**

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## get_version

> <Version> get_version(opts)

The API version, the kernel version and the schema hashes.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContractApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The API version, the kernel version and the schema hashes.
  result = api_instance.get_version(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContractApi->get_version: #{e}"
end
```

#### Using the get_version_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Version>, Integer, Hash)> get_version_with_http_info(opts)

```ruby
begin
  # The API version, the kernel version and the schema hashes.
  data, status_code, headers = api_instance.get_version_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Version>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContractApi->get_version_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**Version**](Version.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

