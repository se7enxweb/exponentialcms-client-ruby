# ExponentialCMS::UsersApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**users_get**](UsersApi.md#users_get) | **GET** /users/{id} | One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through. |
| [**users_groups**](UsersApi.md#users_groups) | **GET** /users/groups | The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each. |
| [**users_list**](UsersApi.md#users_list) | **GET** /users | The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles. |


## users_get

> <UsersUser> users_get(id, opts)

One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UsersApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through.
  result = api_instance.users_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UsersApi->users_get: #{e}"
end
```

#### Using the users_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UsersUser>, Integer, Hash)> users_get_with_http_info(id, opts)

```ruby
begin
  # One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through.
  data, status_code, headers = api_instance.users_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UsersUser>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UsersApi->users_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**UsersUser**](UsersUser.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## users_groups

> <UsersGroups> users_groups(opts)

The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UsersApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each.
  result = api_instance.users_groups(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UsersApi->users_groups: #{e}"
end
```

#### Using the users_groups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UsersGroups>, Integer, Hash)> users_groups_with_http_info(opts)

```ruby
begin
  # The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each.
  data, status_code, headers = api_instance.users_groups_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UsersGroups>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UsersApi->users_groups_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**UsersGroups**](UsersGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## users_list

> <UsersList> users_list(opts)

The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UsersApi.new
opts = {
  filter: 'all', # String | duplicate_email only with role/assign; inactive uses days.
  days: 56, # Integer | inactive: not seen for this many days.
  group_node_id: 56, # Integer | Only accounts placed below this group node.
  q: 'q_example', # String | Text the login or name contains (also the address with role/assign).
  sort: 'name', # String | email only with role/assign.
  order: 'asc', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles.
  result = api_instance.users_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UsersApi->users_list: #{e}"
end
```

#### Using the users_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UsersList>, Integer, Hash)> users_list_with_http_info(opts)

```ruby
begin
  # The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles.
  data, status_code, headers = api_instance.users_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UsersList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UsersApi->users_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **filter** | **String** | duplicate_email only with role/assign; inactive uses days. | [optional][default to &#39;all&#39;] |
| **days** | **Integer** | inactive: not seen for this many days. | [optional][default to 180] |
| **group_node_id** | **Integer** | Only accounts placed below this group node. | [optional] |
| **q** | **String** | Text the login or name contains (also the address with role/assign). | [optional] |
| **sort** | **String** | email only with role/assign. | [optional][default to &#39;name&#39;] |
| **order** | **String** |  | [optional][default to &#39;asc&#39;] |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**UsersList**](UsersList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

