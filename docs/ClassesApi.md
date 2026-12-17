# ExponentialCMS::ClassesApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_class**](ClassesApi.md#get_class) | **GET** /classes/{identifier} | One content class. |
| [**list_classes**](ClassesApi.md#list_classes) | **GET** /classes | The content classes of the API and their fields. |


## get_class

> <ContentClass> get_class(identifier, opts)

One content class.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ClassesApi.new
identifier = 'identifier_example' # String | The class identifier.
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One content class.
  result = api_instance.get_class(identifier, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ClassesApi->get_class: #{e}"
end
```

#### Using the get_class_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentClass>, Integer, Hash)> get_class_with_http_info(identifier, opts)

```ruby
begin
  # One content class.
  data, status_code, headers = api_instance.get_class_with_http_info(identifier, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentClass>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ClassesApi->get_class_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **identifier** | **String** | The class identifier. |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentClass**](ContentClass.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## list_classes

> <ContentClassList> list_classes(opts)

The content classes of the API and their fields.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ClassesApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The content classes of the API and their fields.
  result = api_instance.list_classes(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ClassesApi->list_classes: #{e}"
end
```

#### Using the list_classes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentClassList>, Integer, Hash)> list_classes_with_http_info(opts)

```ruby
begin
  # The content classes of the API and their fields.
  data, status_code, headers = api_instance.list_classes_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentClassList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ClassesApi->list_classes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentClassList**](ContentClassList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

