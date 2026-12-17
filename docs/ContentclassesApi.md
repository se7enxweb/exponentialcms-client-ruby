# ExponentialCMS::ContentclassesApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**contentclasses_datatypes**](ContentclassesApi.md#contentclasses_datatypes) | **GET** /contentclasses/datatypes | The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used. |
| [**contentclasses_get**](ContentclassesApi.md#contentclasses_get) | **GET** /contentclasses/{id} | One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition. |
| [**contentclasses_groups**](ContentclassesApi.md#contentclasses_groups) | **GET** /contentclasses/groups | The class groups by name, with how many classes each has. |
| [**contentclasses_list**](ContentclassesApi.md#contentclasses_list) | **GET** /contentclasses | The defined content classes by name: ids, groups, object counts, whether the content API serves them. |


## contentclasses_datatypes

> <ContentclassesDatatypes> contentclasses_datatypes(opts)

The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentclassesApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.
  result = api_instance.contentclasses_datatypes(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_datatypes: #{e}"
end
```

#### Using the contentclasses_datatypes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentclassesDatatypes>, Integer, Hash)> contentclasses_datatypes_with_http_info(opts)

```ruby
begin
  # The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.
  data, status_code, headers = api_instance.contentclasses_datatypes_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentclassesDatatypes>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_datatypes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentclassesDatatypes**](ContentclassesDatatypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contentclasses_get

> <ContentclassesClass> contentclasses_get(id, opts)

One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentclassesApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.
  result = api_instance.contentclasses_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_get: #{e}"
end
```

#### Using the contentclasses_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentclassesClass>, Integer, Hash)> contentclasses_get_with_http_info(id, opts)

```ruby
begin
  # One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.
  data, status_code, headers = api_instance.contentclasses_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentclassesClass>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentclassesClass**](ContentclassesClass.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contentclasses_groups

> <ContentclassesGroups> contentclasses_groups(opts)

The class groups by name, with how many classes each has.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentclassesApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The class groups by name, with how many classes each has.
  result = api_instance.contentclasses_groups(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_groups: #{e}"
end
```

#### Using the contentclasses_groups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentclassesGroups>, Integer, Hash)> contentclasses_groups_with_http_info(opts)

```ruby
begin
  # The class groups by name, with how many classes each has.
  data, status_code, headers = api_instance.contentclasses_groups_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentclassesGroups>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_groups_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentclassesGroups**](ContentclassesGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## contentclasses_list

> <ContentclassesList> contentclasses_list(opts)

The defined content classes by name: ids, groups, object counts, whether the content API serves them.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentclassesApi.new
opts = {
  group_id: 56, # Integer | Only the classes of this group.
  q: 'q_example', # String | Text the name or identifier contains.
  remote_id: 'remote_id_example', # String | Only the class with this remote id.
  container: true, # Boolean | Only containers (true) or only the others (false).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The defined content classes by name: ids, groups, object counts, whether the content API serves them.
  result = api_instance.contentclasses_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_list: #{e}"
end
```

#### Using the contentclasses_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentclassesList>, Integer, Hash)> contentclasses_list_with_http_info(opts)

```ruby
begin
  # The defined content classes by name: ids, groups, object counts, whether the content API serves them.
  data, status_code, headers = api_instance.contentclasses_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentclassesList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentclassesApi->contentclasses_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **Integer** | Only the classes of this group. | [optional] |
| **q** | **String** | Text the name or identifier contains. | [optional] |
| **remote_id** | **String** | Only the class with this remote id. | [optional] |
| **container** | **Boolean** | Only containers (true) or only the others (false). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentclassesList**](ContentclassesList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

