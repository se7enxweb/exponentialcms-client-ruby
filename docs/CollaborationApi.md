# ExponentialCMS::CollaborationApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**collaboration_groups**](CollaborationApi.md#collaboration_groups) | **GET** /collaboration/groups | The requester&#39;s collaboration groups, with their item and unread counts. |
| [**collaboration_groups_create**](CollaborationApi.md#collaboration_groups_create) | **POST** /collaboration/groups | Creates a group of the requester, as the collaboration page does. |
| [**collaboration_groups_delete**](CollaborationApi.md#collaboration_groups_delete) | **DELETE** /collaboration/groups/{id} | Deletes a group of the requester and its subgroups; their items go to the main group, never away. |
| [**collaboration_groups_rename**](CollaborationApi.md#collaboration_groups_rename) | **PATCH** /collaboration/groups/{id} | Renames a group of the requester; never the main group. |
| [**collaboration_item**](CollaborationApi.md#collaboration_item) | **GET** /collaboration/items/{id} | One item with its participants and messages (by user id and name only). Reading it does not mark it read. |
| [**collaboration_items**](CollaborationApi.md#collaboration_items) | **GET** /collaboration/items | The requester&#39;s collaboration items by group, state, role, type and read state, newest first. |
| [**collaboration_items_mark_read**](CollaborationApi.md#collaboration_items_mark_read) | **POST** /collaboration/items/{id}/read | Marks an item and its messages read for the requester, as opening it on the collaboration page does. |
| [**collaboration_items_move**](CollaborationApi.md#collaboration_items_move) | **POST** /collaboration/items/{id}/group | Files an item the requester takes part in into one of the requester&#39;s groups. |
| [**collaboration_messages_add**](CollaborationApi.md#collaboration_messages_add) | **POST** /collaboration/items/{id}/messages | Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting. |


## collaboration_groups

> <CollaborationGroups> collaboration_groups(opts)

The requester's collaboration groups, with their item and unread counts.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The requester's collaboration groups, with their item and unread counts.
  result = api_instance.collaboration_groups(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups: #{e}"
end
```

#### Using the collaboration_groups_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationGroups>, Integer, Hash)> collaboration_groups_with_http_info(opts)

```ruby
begin
  # The requester's collaboration groups, with their item and unread counts.
  data, status_code, headers = api_instance.collaboration_groups_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationGroups>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CollaborationGroups**](CollaborationGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## collaboration_groups_create

> <CollaborationGroup> collaboration_groups_create(collaboration_groups_create_request)

Creates a group of the requester, as the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
collaboration_groups_create_request = ExponentialCMS::CollaborationGroupsCreateRequest.new({title: 'title_example'}) # CollaborationGroupsCreateRequest | 

begin
  # Creates a group of the requester, as the collaboration page does.
  result = api_instance.collaboration_groups_create(collaboration_groups_create_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups_create: #{e}"
end
```

#### Using the collaboration_groups_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationGroup>, Integer, Hash)> collaboration_groups_create_with_http_info(collaboration_groups_create_request)

```ruby
begin
  # Creates a group of the requester, as the collaboration page does.
  data, status_code, headers = api_instance.collaboration_groups_create_with_http_info(collaboration_groups_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationGroup>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **collaboration_groups_create_request** | [**CollaborationGroupsCreateRequest**](CollaborationGroupsCreateRequest.md) |  |  |

### Return type

[**CollaborationGroup**](CollaborationGroup.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## collaboration_groups_delete

> <CollaborationGroupDeleted> collaboration_groups_delete(id)

Deletes a group of the requester and its subgroups; their items go to the main group, never away.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
id = 56 # Integer | 

begin
  # Deletes a group of the requester and its subgroups; their items go to the main group, never away.
  result = api_instance.collaboration_groups_delete(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups_delete: #{e}"
end
```

#### Using the collaboration_groups_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationGroupDeleted>, Integer, Hash)> collaboration_groups_delete_with_http_info(id)

```ruby
begin
  # Deletes a group of the requester and its subgroups; their items go to the main group, never away.
  data, status_code, headers = api_instance.collaboration_groups_delete_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationGroupDeleted>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**CollaborationGroupDeleted**](CollaborationGroupDeleted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## collaboration_groups_rename

> <CollaborationGroup> collaboration_groups_rename(id, collaboration_groups_rename_request)

Renames a group of the requester; never the main group.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
id = 56 # Integer | 
collaboration_groups_rename_request = ExponentialCMS::CollaborationGroupsRenameRequest.new({title: 'title_example'}) # CollaborationGroupsRenameRequest | 

begin
  # Renames a group of the requester; never the main group.
  result = api_instance.collaboration_groups_rename(id, collaboration_groups_rename_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups_rename: #{e}"
end
```

#### Using the collaboration_groups_rename_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationGroup>, Integer, Hash)> collaboration_groups_rename_with_http_info(id, collaboration_groups_rename_request)

```ruby
begin
  # Renames a group of the requester; never the main group.
  data, status_code, headers = api_instance.collaboration_groups_rename_with_http_info(id, collaboration_groups_rename_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationGroup>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_groups_rename_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **collaboration_groups_rename_request** | [**CollaborationGroupsRenameRequest**](CollaborationGroupsRenameRequest.md) |  |  |

### Return type

[**CollaborationGroup**](CollaborationGroup.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## collaboration_item

> <CollaborationItemDetail> collaboration_item(id, opts)

One item with its participants and messages (by user id and name only). Reading it does not mark it read.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
id = 56 # Integer | 
opts = {
  message_limit: 56, # Integer | 
  message_offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One item with its participants and messages (by user id and name only). Reading it does not mark it read.
  result = api_instance.collaboration_item(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_item: #{e}"
end
```

#### Using the collaboration_item_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationItemDetail>, Integer, Hash)> collaboration_item_with_http_info(id, opts)

```ruby
begin
  # One item with its participants and messages (by user id and name only). Reading it does not mark it read.
  data, status_code, headers = api_instance.collaboration_item_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationItemDetail>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_item_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **message_limit** | **Integer** |  | [optional][default to 50] |
| **message_offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CollaborationItemDetail**](CollaborationItemDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## collaboration_items

> <CollaborationItems> collaboration_items(opts)

The requester's collaboration items by group, state, role, type and read state, newest first.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
opts = {
  group_id: 56, # Integer | 0: every group.
  status: 'all', # String | 
  role: 'all', # String | 
  type: 'type_example', # String | A collaboration type (ezapprove ...).
  read: 'all', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The requester's collaboration items by group, state, role, type and read state, newest first.
  result = api_instance.collaboration_items(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_items: #{e}"
end
```

#### Using the collaboration_items_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationItems>, Integer, Hash)> collaboration_items_with_http_info(opts)

```ruby
begin
  # The requester's collaboration items by group, state, role, type and read state, newest first.
  data, status_code, headers = api_instance.collaboration_items_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationItems>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_items_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **Integer** | 0: every group. | [optional][default to 0] |
| **status** | **String** |  | [optional][default to &#39;all&#39;] |
| **role** | **String** |  | [optional][default to &#39;all&#39;] |
| **type** | **String** | A collaboration type (ezapprove ...). | [optional] |
| **read** | **String** |  | [optional][default to &#39;all&#39;] |
| **limit** | **Integer** |  | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CollaborationItems**](CollaborationItems.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## collaboration_items_mark_read

> <CollaborationItem> collaboration_items_mark_read(id)

Marks an item and its messages read for the requester, as opening it on the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
id = 56 # Integer | 

begin
  # Marks an item and its messages read for the requester, as opening it on the collaboration page does.
  result = api_instance.collaboration_items_mark_read(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_items_mark_read: #{e}"
end
```

#### Using the collaboration_items_mark_read_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationItem>, Integer, Hash)> collaboration_items_mark_read_with_http_info(id)

```ruby
begin
  # Marks an item and its messages read for the requester, as opening it on the collaboration page does.
  data, status_code, headers = api_instance.collaboration_items_mark_read_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationItem>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_items_mark_read_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**CollaborationItem**](CollaborationItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## collaboration_items_move

> <CollaborationItem> collaboration_items_move(id, collaboration_items_move_request)

Files an item the requester takes part in into one of the requester's groups.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
id = 56 # Integer | 
collaboration_items_move_request = ExponentialCMS::CollaborationItemsMoveRequest.new({group_id: 37}) # CollaborationItemsMoveRequest | 

begin
  # Files an item the requester takes part in into one of the requester's groups.
  result = api_instance.collaboration_items_move(id, collaboration_items_move_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_items_move: #{e}"
end
```

#### Using the collaboration_items_move_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationItem>, Integer, Hash)> collaboration_items_move_with_http_info(id, collaboration_items_move_request)

```ruby
begin
  # Files an item the requester takes part in into one of the requester's groups.
  data, status_code, headers = api_instance.collaboration_items_move_with_http_info(id, collaboration_items_move_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationItem>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_items_move_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **collaboration_items_move_request** | [**CollaborationItemsMoveRequest**](CollaborationItemsMoveRequest.md) |  |  |

### Return type

[**CollaborationItem**](CollaborationItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## collaboration_messages_add

> <CollaborationMessage> collaboration_messages_add(id, collaboration_messages_add_request)

Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CollaborationApi.new
id = 56 # Integer | 
collaboration_messages_add_request = ExponentialCMS::CollaborationMessagesAddRequest.new({text: 'text_example'}) # CollaborationMessagesAddRequest | 

begin
  # Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.
  result = api_instance.collaboration_messages_add(id, collaboration_messages_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_messages_add: #{e}"
end
```

#### Using the collaboration_messages_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CollaborationMessage>, Integer, Hash)> collaboration_messages_add_with_http_info(id, collaboration_messages_add_request)

```ruby
begin
  # Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.
  data, status_code, headers = api_instance.collaboration_messages_add_with_http_info(id, collaboration_messages_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CollaborationMessage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CollaborationApi->collaboration_messages_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **collaboration_messages_add_request** | [**CollaborationMessagesAddRequest**](CollaborationMessagesAddRequest.md) |  |  |

### Return type

[**CollaborationMessage**](CollaborationMessage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

