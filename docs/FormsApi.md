# ExponentialCMS::FormsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**forms_definition**](FormsApi.md#forms_definition) | **GET** /forms/forms/{nodeId} | The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission. |
| [**forms_submissions**](FormsApi.md#forms_submissions) | **GET** /forms/forms/{nodeId}/submissions | The submissions of a form, newest first. |
| [**forms_submit**](FormsApi.md#forms_submit) | **POST** /forms/forms/{nodeId}/submissions | Submit a form as the form view does: its rules, the datatypes&#39; validation, the collector&#39;s mail. |


## forms_definition

> <FormsDefinition> forms_definition(node_id, opts)

The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::FormsApi.new
node_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.
  result = api_instance.forms_definition(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FormsApi->forms_definition: #{e}"
end
```

#### Using the forms_definition_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<FormsDefinition>, Integer, Hash)> forms_definition_with_http_info(node_id, opts)

```ruby
begin
  # The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.
  data, status_code, headers = api_instance.forms_definition_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <FormsDefinition>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FormsApi->forms_definition_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**FormsDefinition**](FormsDefinition.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## forms_submissions

> <FormsSubmissions> forms_submissions(node_id, opts)

The submissions of a form, newest first.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::FormsApi.new
node_id = 56 # Integer | 
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The submissions of a form, newest first.
  result = api_instance.forms_submissions(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FormsApi->forms_submissions: #{e}"
end
```

#### Using the forms_submissions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<FormsSubmissions>, Integer, Hash)> forms_submissions_with_http_info(node_id, opts)

```ruby
begin
  # The submissions of a form, newest first.
  data, status_code, headers = api_instance.forms_submissions_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <FormsSubmissions>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FormsApi->forms_submissions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**FormsSubmissions**](FormsSubmissions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## forms_submit

> <FormsSubmitted> forms_submit(node_id, forms_submit_request)

Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::FormsApi.new
node_id = 56 # Integer | 
forms_submit_request = ExponentialCMS::FormsSubmitRequest.new({values: 3.56}) # FormsSubmitRequest | 

begin
  # Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.
  result = api_instance.forms_submit(node_id, forms_submit_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FormsApi->forms_submit: #{e}"
end
```

#### Using the forms_submit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<FormsSubmitted>, Integer, Hash)> forms_submit_with_http_info(node_id, forms_submit_request)

```ruby
begin
  # Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.
  data, status_code, headers = api_instance.forms_submit_with_http_info(node_id, forms_submit_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <FormsSubmitted>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling FormsApi->forms_submit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **forms_submit_request** | [**FormsSubmitRequest**](FormsSubmitRequest.md) |  |  |

### Return type

[**FormsSubmitted**](FormsSubmitted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

