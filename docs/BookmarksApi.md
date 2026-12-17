# ExponentialCMS::BookmarksApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**bookmarks_add**](BookmarksApi.md#bookmarks_add) | **POST** /bookmarks/bookmarks | Bookmarks a node the user may read, optionally in one of their folders. |
| [**bookmarks_folders**](BookmarksApi.md#bookmarks_folders) | **GET** /bookmarks/folders | The user&#39;s bookmark folders. |
| [**bookmarks_list**](BookmarksApi.md#bookmarks_list) | **GET** /bookmarks/bookmarks | The user&#39;s bookmarks: all of them, or those of one folder (0: the top level). |
| [**bookmarks_remove**](BookmarksApi.md#bookmarks_remove) | **DELETE** /bookmarks/bookmarks/{id} | Removes one of the user&#39;s bookmarks. |


## bookmarks_add

> <BookmarksBookmark> bookmarks_add(bookmarks_add_request)

Bookmarks a node the user may read, optionally in one of their folders.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BookmarksApi.new
bookmarks_add_request = ExponentialCMS::BookmarksAddRequest.new({node_id: 37}) # BookmarksAddRequest | 

begin
  # Bookmarks a node the user may read, optionally in one of their folders.
  result = api_instance.bookmarks_add(bookmarks_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_add: #{e}"
end
```

#### Using the bookmarks_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BookmarksBookmark>, Integer, Hash)> bookmarks_add_with_http_info(bookmarks_add_request)

```ruby
begin
  # Bookmarks a node the user may read, optionally in one of their folders.
  data, status_code, headers = api_instance.bookmarks_add_with_http_info(bookmarks_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BookmarksBookmark>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bookmarks_add_request** | [**BookmarksAddRequest**](BookmarksAddRequest.md) |  |  |

### Return type

[**BookmarksBookmark**](BookmarksBookmark.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## bookmarks_folders

> <BookmarksFolders> bookmarks_folders(opts)

The user's bookmark folders.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BookmarksApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The user's bookmark folders.
  result = api_instance.bookmarks_folders(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_folders: #{e}"
end
```

#### Using the bookmarks_folders_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BookmarksFolders>, Integer, Hash)> bookmarks_folders_with_http_info(opts)

```ruby
begin
  # The user's bookmark folders.
  data, status_code, headers = api_instance.bookmarks_folders_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BookmarksFolders>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_folders_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**BookmarksFolders**](BookmarksFolders.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## bookmarks_list

> <BookmarksBookmarks> bookmarks_list(opts)

The user's bookmarks: all of them, or those of one folder (0: the top level).

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BookmarksApi.new
opts = {
  folder_id: 56, # Integer | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The user's bookmarks: all of them, or those of one folder (0: the top level).
  result = api_instance.bookmarks_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_list: #{e}"
end
```

#### Using the bookmarks_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BookmarksBookmarks>, Integer, Hash)> bookmarks_list_with_http_info(opts)

```ruby
begin
  # The user's bookmarks: all of them, or those of one folder (0: the top level).
  data, status_code, headers = api_instance.bookmarks_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BookmarksBookmarks>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **folder_id** | **Integer** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**BookmarksBookmarks**](BookmarksBookmarks.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## bookmarks_remove

> <BookmarksBookmarks> bookmarks_remove(id)

Removes one of the user's bookmarks.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BookmarksApi.new
id = 56 # Integer | 

begin
  # Removes one of the user's bookmarks.
  result = api_instance.bookmarks_remove(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_remove: #{e}"
end
```

#### Using the bookmarks_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BookmarksBookmarks>, Integer, Hash)> bookmarks_remove_with_http_info(id)

```ruby
begin
  # Removes one of the user's bookmarks.
  data, status_code, headers = api_instance.bookmarks_remove_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BookmarksBookmarks>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BookmarksApi->bookmarks_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**BookmarksBookmarks**](BookmarksBookmarks.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

