# ExponentialCMS::UrlaliasesApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**urlaliases_node**](UrlaliasesApi.md#urlaliases_node) | **GET** /urlaliases/nodes/{nodeId} | The addresses of a node: the generated one per language and its custom aliases, paged. |
| [**urlaliases_node_add**](UrlaliasesApi.md#urlaliases_node_add) | **POST** /urlaliases/nodes/{nodeId}/aliases | Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way. |
| [**urlaliases_node_remove**](UrlaliasesApi.md#urlaliases_node_remove) | **DELETE** /urlaliases/nodes/{nodeId}/aliases/{key} | Removes one custom alias of a node. |
| [**urlaliases_wildcards**](UrlaliasesApi.md#urlaliases_wildcards) | **GET** /urlaliases/wildcards | The URL wildcards, by text and kind, as the wildcard page lists them. |
| [**urlaliases_wildcards_add**](UrlaliasesApi.md#urlaliases_wildcards_add) | **POST** /urlaliases/wildcards | Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern. |
| [**urlaliases_wildcards_remove**](UrlaliasesApi.md#urlaliases_wildcards_remove) | **DELETE** /urlaliases/wildcards/{id} | Removes one wildcard. |


## urlaliases_node

> <UrlaliasesNode> urlaliases_node(node_id, opts)

The addresses of a node: the generated one per language and its custom aliases, paged.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UrlaliasesApi.new
node_id = 56 # Integer | 
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The addresses of a node: the generated one per language and its custom aliases, paged.
  result = api_instance.urlaliases_node(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_node: #{e}"
end
```

#### Using the urlaliases_node_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UrlaliasesNode>, Integer, Hash)> urlaliases_node_with_http_info(node_id, opts)

```ruby
begin
  # The addresses of a node: the generated one per language and its custom aliases, paged.
  data, status_code, headers = api_instance.urlaliases_node_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UrlaliasesNode>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_node_with_http_info: #{e}"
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

[**UrlaliasesNode**](UrlaliasesNode.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## urlaliases_node_add

> <UrlaliasesAdded> urlaliases_node_add(node_id, urlaliases_node_add_request)

Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UrlaliasesApi.new
node_id = 56 # Integer | 
urlaliases_node_add_request = ExponentialCMS::UrlaliasesNodeAddRequest.new({_alias: '_alias_example', language: 'language_example'}) # UrlaliasesNodeAddRequest | 

begin
  # Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
  result = api_instance.urlaliases_node_add(node_id, urlaliases_node_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_node_add: #{e}"
end
```

#### Using the urlaliases_node_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UrlaliasesAdded>, Integer, Hash)> urlaliases_node_add_with_http_info(node_id, urlaliases_node_add_request)

```ruby
begin
  # Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
  data, status_code, headers = api_instance.urlaliases_node_add_with_http_info(node_id, urlaliases_node_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UrlaliasesAdded>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_node_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **urlaliases_node_add_request** | [**UrlaliasesNodeAddRequest**](UrlaliasesNodeAddRequest.md) |  |  |

### Return type

[**UrlaliasesAdded**](UrlaliasesAdded.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## urlaliases_node_remove

> <UrlaliasesRemoved> urlaliases_node_remove(node_id, key)

Removes one custom alias of a node.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UrlaliasesApi.new
node_id = 56 # Integer | 
key = 'key_example' # String | 

begin
  # Removes one custom alias of a node.
  result = api_instance.urlaliases_node_remove(node_id, key)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_node_remove: #{e}"
end
```

#### Using the urlaliases_node_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UrlaliasesRemoved>, Integer, Hash)> urlaliases_node_remove_with_http_info(node_id, key)

```ruby
begin
  # Removes one custom alias of a node.
  data, status_code, headers = api_instance.urlaliases_node_remove_with_http_info(node_id, key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UrlaliasesRemoved>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_node_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **key** | **String** |  |  |

### Return type

[**UrlaliasesRemoved**](UrlaliasesRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## urlaliases_wildcards

> <UrlaliasesWildcards> urlaliases_wildcards(opts)

The URL wildcards, by text and kind, as the wildcard page lists them.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UrlaliasesApi.new
opts = {
  q: 'q_example', # String | Text the pattern or the destination contains.
  kind: 'all', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The URL wildcards, by text and kind, as the wildcard page lists them.
  result = api_instance.urlaliases_wildcards(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_wildcards: #{e}"
end
```

#### Using the urlaliases_wildcards_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UrlaliasesWildcards>, Integer, Hash)> urlaliases_wildcards_with_http_info(opts)

```ruby
begin
  # The URL wildcards, by text and kind, as the wildcard page lists them.
  data, status_code, headers = api_instance.urlaliases_wildcards_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UrlaliasesWildcards>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_wildcards_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** | Text the pattern or the destination contains. | [optional] |
| **kind** | **String** |  | [optional][default to &#39;all&#39;] |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**UrlaliasesWildcards**](UrlaliasesWildcards.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## urlaliases_wildcards_add

> <UrlaliasesWildcard> urlaliases_wildcards_add(urlaliases_wildcards_add_request)

Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UrlaliasesApi.new
urlaliases_wildcards_add_request = ExponentialCMS::UrlaliasesWildcardsAddRequest.new({source: 'source_example', destination: 'destination_example'}) # UrlaliasesWildcardsAddRequest | 

begin
  # Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
  result = api_instance.urlaliases_wildcards_add(urlaliases_wildcards_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_wildcards_add: #{e}"
end
```

#### Using the urlaliases_wildcards_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UrlaliasesWildcard>, Integer, Hash)> urlaliases_wildcards_add_with_http_info(urlaliases_wildcards_add_request)

```ruby
begin
  # Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
  data, status_code, headers = api_instance.urlaliases_wildcards_add_with_http_info(urlaliases_wildcards_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UrlaliasesWildcard>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_wildcards_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **urlaliases_wildcards_add_request** | [**UrlaliasesWildcardsAddRequest**](UrlaliasesWildcardsAddRequest.md) |  |  |

### Return type

[**UrlaliasesWildcard**](UrlaliasesWildcard.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## urlaliases_wildcards_remove

> <UrlaliasesRemoved> urlaliases_wildcards_remove(id)

Removes one wildcard.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::UrlaliasesApi.new
id = 56 # Integer | 

begin
  # Removes one wildcard.
  result = api_instance.urlaliases_wildcards_remove(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_wildcards_remove: #{e}"
end
```

#### Using the urlaliases_wildcards_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UrlaliasesRemoved>, Integer, Hash)> urlaliases_wildcards_remove_with_http_info(id)

```ruby
begin
  # Removes one wildcard.
  data, status_code, headers = api_instance.urlaliases_wildcards_remove_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UrlaliasesRemoved>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling UrlaliasesApi->urlaliases_wildcards_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**UrlaliasesRemoved**](UrlaliasesRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

