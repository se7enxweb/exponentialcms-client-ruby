# ExponentialCMS::AccessApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**access_capabilities**](AccessApi.md#access_capabilities) | **GET** /access/capabilities | What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages). |
| [**access_check**](AccessApi.md#access_check) | **GET** /access/check | Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no. |


## access_capabilities

> <AccessCapabilities> access_capabilities(node_ids, opts)

What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages).

Optional: part of the feature set access; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccessApi.new
node_ids = [37] # Array<Integer> | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages).
  result = api_instance.access_capabilities(node_ids, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccessApi->access_capabilities: #{e}"
end
```

#### Using the access_capabilities_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccessCapabilities>, Integer, Hash)> access_capabilities_with_http_info(node_ids, opts)

```ruby
begin
  # What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages).
  data, status_code, headers = api_instance.access_capabilities_with_http_info(node_ids, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccessCapabilities>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccessApi->access_capabilities_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_ids** | [**Array&lt;Integer&gt;**](Integer.md) |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccessCapabilities**](AccessCapabilities.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## access_check

> <AccessChecks> access_check(functions, opts)

Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no.

Optional: part of the feature set access; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccessApi.new
functions = ['inner_example'] # Array<String> | module/function pairs.
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no.
  result = api_instance.access_check(functions, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccessApi->access_check: #{e}"
end
```

#### Using the access_check_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccessChecks>, Integer, Hash)> access_check_with_http_info(functions, opts)

```ruby
begin
  # Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no.
  data, status_code, headers = api_instance.access_check_with_http_info(functions, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccessChecks>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccessApi->access_check_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **functions** | [**Array&lt;String&gt;**](String.md) | module/function pairs. |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccessChecks**](AccessChecks.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

