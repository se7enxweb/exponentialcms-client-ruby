# ExponentialCMS::SeoApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**seo_alternates**](SeoApi.md#seo_alternates) | **GET** /seo/alternates/{nodeId} | The address of a location in each language it is translated into (hreflang). |
| [**seo_redirects**](SeoApi.md#seo_redirects) | **GET** /seo/redirects | The redirects of old addresses (exp_url_redirect), newest change first. |
| [**seo_resolve**](SeoApi.md#seo_resolve) | **GET** /seo/resolve | What the site does with an address: content, a redirect with its status and target, a module, or not found. |
| [**seo_sitemap**](SeoApi.md#seo_sitemap) | **GET** /seo/sitemap | The visible locations of a subtree the requester may read, paged, with address and last change. |


## seo_alternates

> <SeoAlternates> seo_alternates(node_id, opts)

The address of a location in each language it is translated into (hreflang).

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SeoApi.new
node_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The address of a location in each language it is translated into (hreflang).
  result = api_instance.seo_alternates(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_alternates: #{e}"
end
```

#### Using the seo_alternates_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SeoAlternates>, Integer, Hash)> seo_alternates_with_http_info(node_id, opts)

```ruby
begin
  # The address of a location in each language it is translated into (hreflang).
  data, status_code, headers = api_instance.seo_alternates_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SeoAlternates>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_alternates_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SeoAlternates**](SeoAlternates.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## seo_redirects

> <SeoRedirects> seo_redirects(opts)

The redirects of old addresses (exp_url_redirect), newest change first.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SeoApi.new
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The redirects of old addresses (exp_url_redirect), newest change first.
  result = api_instance.seo_redirects(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_redirects: #{e}"
end
```

#### Using the seo_redirects_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SeoRedirects>, Integer, Hash)> seo_redirects_with_http_info(opts)

```ruby
begin
  # The redirects of old addresses (exp_url_redirect), newest change first.
  data, status_code, headers = api_instance.seo_redirects_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SeoRedirects>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_redirects_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 100] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SeoRedirects**](SeoRedirects.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## seo_resolve

> <SeoResolution> seo_resolve(path, opts)

What the site does with an address: content, a redirect with its status and target, a module, or not found.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SeoApi.new
path = 'path_example' # String | The path inside the siteaccess (/about/company); / is the start page.
opts = {
  query: 'query_example', # String | The query of the address, for redirects of old addresses with one (id=12).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # What the site does with an address: content, a redirect with its status and target, a module, or not found.
  result = api_instance.seo_resolve(path, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_resolve: #{e}"
end
```

#### Using the seo_resolve_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SeoResolution>, Integer, Hash)> seo_resolve_with_http_info(path, opts)

```ruby
begin
  # What the site does with an address: content, a redirect with its status and target, a module, or not found.
  data, status_code, headers = api_instance.seo_resolve_with_http_info(path, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SeoResolution>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_resolve_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | The path inside the siteaccess (/about/company); / is the start page. |  |
| **query** | **String** | The query of the address, for redirects of old addresses with one (id&#x3D;12). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SeoResolution**](SeoResolution.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## seo_sitemap

> <SeoSitemap> seo_sitemap(opts)

The visible locations of a subtree the requester may read, paged, with address and last change.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SeoApi.new
opts = {
  subtree: 56, # Integer | A node id (default: the root node of the siteaccess).
  classes: ['inner_example'], # Array<String> | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The visible locations of a subtree the requester may read, paged, with address and last change.
  result = api_instance.seo_sitemap(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_sitemap: #{e}"
end
```

#### Using the seo_sitemap_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SeoSitemap>, Integer, Hash)> seo_sitemap_with_http_info(opts)

```ruby
begin
  # The visible locations of a subtree the requester may read, paged, with address and last change.
  data, status_code, headers = api_instance.seo_sitemap_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SeoSitemap>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SeoApi->seo_sitemap_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subtree** | **Integer** | A node id (default: the root node of the siteaccess). | [optional] |
| **classes** | [**Array&lt;String&gt;**](String.md) |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 500] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SeoSitemap**](SeoSitemap.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

