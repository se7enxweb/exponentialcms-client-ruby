# ExponentialCMS::LinksApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**links_get**](LinksApi.md#links_get) | **GET** /links/{id} | One link and the content that uses it. |
| [**links_list**](LinksApi.md#links_list) | **GET** /links | The external links of published content, by state and text. |
| [**links_set_valid**](LinksApi.md#links_set_valid) | **PATCH** /links/{id} | Marks a link valid or invalid, as \&quot;Set valid\&quot; and \&quot;Set invalid\&quot; of the URL management do. |


## links_get

> <LinksDetail> links_get(id, opts)

One link and the content that uses it.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::LinksApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One link and the content that uses it.
  result = api_instance.links_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling LinksApi->links_get: #{e}"
end
```

#### Using the links_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<LinksDetail>, Integer, Hash)> links_get_with_http_info(id, opts)

```ruby
begin
  # One link and the content that uses it.
  data, status_code, headers = api_instance.links_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <LinksDetail>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling LinksApi->links_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**LinksDetail**](LinksDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## links_list

> <LinksList> links_list(opts)

The external links of published content, by state and text.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::LinksApi.new
opts = {
  valid: true, # Boolean | true: only valid links; false: only broken ones.
  checked: 'never', # String | never: links the link check has not seen yet.
  q: 'q_example', # String | Text the address contains (any case).
  sort: 'address', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The external links of published content, by state and text.
  result = api_instance.links_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling LinksApi->links_list: #{e}"
end
```

#### Using the links_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<LinksList>, Integer, Hash)> links_list_with_http_info(opts)

```ruby
begin
  # The external links of published content, by state and text.
  data, status_code, headers = api_instance.links_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <LinksList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling LinksApi->links_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **valid** | **Boolean** | true: only valid links; false: only broken ones. | [optional] |
| **checked** | **String** | never: links the link check has not seen yet. | [optional] |
| **q** | **String** | Text the address contains (any case). | [optional] |
| **sort** | **String** |  | [optional][default to &#39;address&#39;] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**LinksList**](LinksList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## links_set_valid

> <LinksLink> links_set_valid(id, links_set_valid_request)

Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::LinksApi.new
id = 56 # Integer | 
links_set_valid_request = ExponentialCMS::LinksSetValidRequest.new({valid: false}) # LinksSetValidRequest | 

begin
  # Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.
  result = api_instance.links_set_valid(id, links_set_valid_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling LinksApi->links_set_valid: #{e}"
end
```

#### Using the links_set_valid_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<LinksLink>, Integer, Hash)> links_set_valid_with_http_info(id, links_set_valid_request)

```ruby
begin
  # Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.
  data, status_code, headers = api_instance.links_set_valid_with_http_info(id, links_set_valid_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <LinksLink>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling LinksApi->links_set_valid_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **links_set_valid_request** | [**LinksSetValidRequest**](LinksSetValidRequest.md) |  |  |

### Return type

[**LinksLink**](LinksLink.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

