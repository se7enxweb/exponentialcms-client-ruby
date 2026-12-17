# ExponentialCMS::ContentApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_content**](ContentApi.md#get_content) | **GET** /content/{contentId} | Content by its id. |
| [**get_content_by_remote_id**](ContentApi.md#get_content_by_remote_id) | **GET** /content/remote/{remoteId} | Content by its remote id. |
| [**get_location**](ContentApi.md#get_location) | **GET** /locations/{locationId} | The content at a location. |
| [**list_children**](ContentApi.md#list_children) | **GET** /locations/{locationId}/children | The content below a location. |
| [**resolve_path**](ContentApi.md#resolve_path) | **GET** /resolve | The content at a URL alias of the site (/about/company). |
| [**search**](ContentApi.md#search) | **GET** /search | Search with the search engine of the site. |


## get_content

> <Content> get_content(content_id, opts)

Content by its id.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentApi.new
content_id = 56 # Integer | The content object id.
opts = {
  lang: 'lang_example', # String | The translation to read (eng-GB); default: the siteaccess languages in order.
  image_aliases: 'image_aliases_example', # String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Content by its id.
  result = api_instance.get_content(content_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->get_content: #{e}"
end
```

#### Using the get_content_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Content>, Integer, Hash)> get_content_with_http_info(content_id, opts)

```ruby
begin
  # Content by its id.
  data, status_code, headers = api_instance.get_content_with_http_info(content_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Content>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->get_content_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** | The content object id. |  |
| **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## get_content_by_remote_id

> <Content> get_content_by_remote_id(remote_id, opts)

Content by its remote id.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentApi.new
remote_id = 'remote_id_example' # String | The remote id of the content object.
opts = {
  lang: 'lang_example', # String | The translation to read (eng-GB); default: the siteaccess languages in order.
  image_aliases: 'image_aliases_example', # String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Content by its remote id.
  result = api_instance.get_content_by_remote_id(remote_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->get_content_by_remote_id: #{e}"
end
```

#### Using the get_content_by_remote_id_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Content>, Integer, Hash)> get_content_by_remote_id_with_http_info(remote_id, opts)

```ruby
begin
  # Content by its remote id.
  data, status_code, headers = api_instance.get_content_by_remote_id_with_http_info(remote_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Content>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->get_content_by_remote_id_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **remote_id** | **String** | The remote id of the content object. |  |
| **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## get_location

> <Content> get_location(location_id, opts)

The content at a location.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentApi.new
location_id = 56 # Integer | The location (node) id.
opts = {
  lang: 'lang_example', # String | The translation to read (eng-GB); default: the siteaccess languages in order.
  image_aliases: 'image_aliases_example', # String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The content at a location.
  result = api_instance.get_location(location_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->get_location: #{e}"
end
```

#### Using the get_location_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Content>, Integer, Hash)> get_location_with_http_info(location_id, opts)

```ruby
begin
  # The content at a location.
  data, status_code, headers = api_instance.get_location_with_http_info(location_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Content>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->get_location_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **location_id** | **Integer** | The location (node) id. |  |
| **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## list_children

> <ContentPage> list_children(location_id, opts)

The content below a location.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentApi.new
location_id = 56 # Integer | The location (node) id.
opts = {
  lang: 'lang_example', # String | The translation to read (eng-GB); default: the siteaccess languages in order.
  image_aliases: 'image_aliases_example', # String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  limit: 56, # Integer | Items per page (rest.ini DefaultLimit, at most MaxLimit).
  offset: 56, # Integer | Items to skip.
  cursor: 'cursor_example', # String | The nextCursor of the page before (instead of offset).
  sort: 'PATH', # String | What the list is sorted by; default: the sorting of the parent location.
  order: 'ASC', # String | ASC or DESC (with sort).
  _class: '_class_example', # String | Comma separated class identifiers: only these.
  depth: 56, # Integer | How deep (default 1: the children).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The content below a location.
  result = api_instance.list_children(location_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->list_children: #{e}"
end
```

#### Using the list_children_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentPage>, Integer, Hash)> list_children_with_http_info(location_id, opts)

```ruby
begin
  # The content below a location.
  data, status_code, headers = api_instance.list_children_with_http_info(location_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentPage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->list_children_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **location_id** | **Integer** | The location (node) id. |  |
| **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **limit** | **Integer** | Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] |
| **offset** | **Integer** | Items to skip. | [optional] |
| **cursor** | **String** | The nextCursor of the page before (instead of offset). | [optional] |
| **sort** | **String** | What the list is sorted by; default: the sorting of the parent location. | [optional] |
| **order** | **String** | ASC or DESC (with sort). | [optional] |
| **_class** | **String** | Comma separated class identifiers: only these. | [optional] |
| **depth** | **Integer** | How deep (default 1: the children). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentPage**](ContentPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## resolve_path

> <Content> resolve_path(opts)

The content at a URL alias of the site (/about/company).

Send urlAlias; path is the same parameter under its old name, deprecated. One of them is required (400 without).

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentApi.new
opts = {
  url_alias: 'url_alias_example', # String | The URL alias; / is the root of the siteaccess.
  path: 'path_example', # String | Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent.
  lang: 'lang_example', # String | The translation to read (eng-GB); default: the siteaccess languages in order.
  image_aliases: 'image_aliases_example', # String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The content at a URL alias of the site (/about/company).
  result = api_instance.resolve_path(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->resolve_path: #{e}"
end
```

#### Using the resolve_path_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Content>, Integer, Hash)> resolve_path_with_http_info(opts)

```ruby
begin
  # The content at a URL alias of the site (/about/company).
  data, status_code, headers = api_instance.resolve_path_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Content>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->resolve_path_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url_alias** | **String** | The URL alias; / is the root of the siteaccess. | [optional] |
| **path** | **String** | Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent. | [optional] |
| **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search

> <ContentPage> search(q, opts)

Search with the search engine of the site.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ContentApi.new
q = 'q_example' # String | The words to search for.
opts = {
  _class: '_class_example', # String | Comma separated class identifiers: only these.
  parent_location_id: 56, # Integer | Only items below this location (default: the root of the siteaccess).
  lang: 'lang_example', # String | The translation to read (eng-GB); default: the siteaccess languages in order.
  image_aliases: 'image_aliases_example', # String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  limit: 56, # Integer | Items per page (rest.ini DefaultLimit, at most MaxLimit).
  offset: 56, # Integer | Items to skip.
  cursor: 'cursor_example', # String | The nextCursor of the page before (instead of offset).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Search with the search engine of the site.
  result = api_instance.search(q, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->search: #{e}"
end
```

#### Using the search_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContentPage>, Integer, Hash)> search_with_http_info(q, opts)

```ruby
begin
  # Search with the search engine of the site.
  data, status_code, headers = api_instance.search_with_http_info(q, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContentPage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ContentApi->search_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** | The words to search for. |  |
| **_class** | **String** | Comma separated class identifiers: only these. | [optional] |
| **parent_location_id** | **Integer** | Only items below this location (default: the root of the siteaccess). | [optional] |
| **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] |
| **image_aliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] |
| **limit** | **Integer** | Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] |
| **offset** | **Integer** | Items to skip. | [optional] |
| **cursor** | **String** | The nextCursor of the page before (instead of offset). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ContentPage**](ContentPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

