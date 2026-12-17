# ExponentialCMS::NavigationApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**navigation_breadcrumb**](NavigationApi.md#navigation_breadcrumb) | **GET** /navigation/breadcrumb | The path from the site&#39;s root to a node, as the requester may read it. |
| [**navigation_menu**](NavigationApi.md#navigation_menu) | **GET** /navigation/menu | The menu below a node (the site&#39;s root by default), up to four levels, as the parent sorts its children. |


## navigation_breadcrumb

> <NavigationBreadcrumb> navigation_breadcrumb(node_id, opts)

The path from the site's root to a node, as the requester may read it.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NavigationApi.new
node_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The path from the site's root to a node, as the requester may read it.
  result = api_instance.navigation_breadcrumb(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NavigationApi->navigation_breadcrumb: #{e}"
end
```

#### Using the navigation_breadcrumb_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NavigationBreadcrumb>, Integer, Hash)> navigation_breadcrumb_with_http_info(node_id, opts)

```ruby
begin
  # The path from the site's root to a node, as the requester may read it.
  data, status_code, headers = api_instance.navigation_breadcrumb_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NavigationBreadcrumb>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NavigationApi->navigation_breadcrumb_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**NavigationBreadcrumb**](NavigationBreadcrumb.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## navigation_menu

> <NavigationMenu> navigation_menu(opts)

The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NavigationApi.new
opts = {
  root_node_id: 56, # Integer | 
  kind: 'top', # String | top or left: the classes of menu.ini [MenuContentSettings]; all: every class.
  classes: ['inner_example'], # Array<String> | These classes instead of the kind's.
  depth: 56, # Integer | 
  limit: 56, # Integer | Children per level at most.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.
  result = api_instance.navigation_menu(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NavigationApi->navigation_menu: #{e}"
end
```

#### Using the navigation_menu_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NavigationMenu>, Integer, Hash)> navigation_menu_with_http_info(opts)

```ruby
begin
  # The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.
  data, status_code, headers = api_instance.navigation_menu_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NavigationMenu>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NavigationApi->navigation_menu_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **root_node_id** | **Integer** |  | [optional] |
| **kind** | **String** | top or left: the classes of menu.ini [MenuContentSettings]; all: every class. | [optional][default to &#39;top&#39;] |
| **classes** | [**Array&lt;String&gt;**](String.md) | These classes instead of the kind&#39;s. | [optional] |
| **depth** | **Integer** |  | [optional][default to 1] |
| **limit** | **Integer** | Children per level at most. | [optional][default to 50] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**NavigationMenu**](NavigationMenu.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

