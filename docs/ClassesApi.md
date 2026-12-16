# ExponentialCMS::ClassesApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_class**](ClassesApi.md#get_class) | **GET** /classes/{identifier} | One content class. |
| [**list_classes**](ClassesApi.md#list_classes) | **GET** /classes | The content classes of the API and their fields. |


## get_class

> <ContentClass> get_class(identifier)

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

begin
  # One content class.
  result = api_instance.get_class(identifier)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ClassesApi->get_class: #{e}"
end
```

#### Using the get_class_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentClass>, Integer, Hash)> get_class_with_http_info(identifier)

```ruby
begin
  # One content class.
  data, status_code, headers = api_instance.get_class_with_http_info(identifier)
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

### Return type

[**ContentClass**](ContentClass.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## list_classes

> <ContentClassList> list_classes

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

begin
  # The content classes of the API and their fields.
  result = api_instance.list_classes
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ClassesApi->list_classes: #{e}"
end
```

#### Using the list_classes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentClassList>, Integer, Hash)> list_classes_with_http_info

```ruby
begin
  # The content classes of the API and their fields.
  data, status_code, headers = api_instance.list_classes_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentClassList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ClassesApi->list_classes_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ContentClassList**](ContentClassList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

