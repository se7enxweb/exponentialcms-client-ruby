# ExponentialCMS::RolesApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**roles_assignments**](RolesApi.md#roles_assignments) | **GET** /roles/{id}/assignments | The users and user groups a role is assigned to, with the limitation of each assignment, by name. |
| [**roles_get**](RolesApi.md#roles_get) | **GET** /roles/{id} | One role with its policies and their limitations. |
| [**roles_list**](RolesApi.md#roles_list) | **GET** /roles | The roles, by name, with how many policies and assignments each has. |


## roles_assignments

> <RolesAssignments> roles_assignments(id, opts)

The users and user groups a role is assigned to, with the limitation of each assignment, by name.

Optional: part of the feature set roles; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::RolesApi.new
id = 56 # Integer | 
opts = {
  q: 'q_example', # String | Text the name of the user or group contains.
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The users and user groups a role is assigned to, with the limitation of each assignment, by name.
  result = api_instance.roles_assignments(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling RolesApi->roles_assignments: #{e}"
end
```

#### Using the roles_assignments_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RolesAssignments>, Integer, Hash)> roles_assignments_with_http_info(id, opts)

```ruby
begin
  # The users and user groups a role is assigned to, with the limitation of each assignment, by name.
  data, status_code, headers = api_instance.roles_assignments_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RolesAssignments>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling RolesApi->roles_assignments_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **q** | **String** | Text the name of the user or group contains. | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**RolesAssignments**](RolesAssignments.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## roles_get

> <RolesDetail> roles_get(id, opts)

One role with its policies and their limitations.

Optional: part of the feature set roles; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::RolesApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One role with its policies and their limitations.
  result = api_instance.roles_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling RolesApi->roles_get: #{e}"
end
```

#### Using the roles_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RolesDetail>, Integer, Hash)> roles_get_with_http_info(id, opts)

```ruby
begin
  # One role with its policies and their limitations.
  data, status_code, headers = api_instance.roles_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RolesDetail>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling RolesApi->roles_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**RolesDetail**](RolesDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## roles_list

> <RolesList> roles_list(opts)

The roles, by name, with how many policies and assignments each has.

Optional: part of the feature set roles; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::RolesApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The roles, by name, with how many policies and assignments each has.
  result = api_instance.roles_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling RolesApi->roles_list: #{e}"
end
```

#### Using the roles_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RolesList>, Integer, Hash)> roles_list_with_http_info(opts)

```ruby
begin
  # The roles, by name, with how many policies and assignments each has.
  data, status_code, headers = api_instance.roles_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RolesList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling RolesApi->roles_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**RolesList**](RolesList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

