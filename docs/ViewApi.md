# ExponentialCMS::ViewApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**view_resolve**](ViewApi.md#view_resolve) | **GET** /view/resolve | The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve. |


## view_resolve

> <ViewResolution> view_resolve(opts)

The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.

Optional: part of the feature set view; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ViewApi.new
opts = {
  path: 'path_example', # String | The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page.
  node_id: 56, # Integer | A location instead of a path.
  view_mode: 'view_mode_example', # String | The view mode (full, line, embed ...); default full, or the mode a path content/view/<mode>/<id> names.
  query: 'query_example', # String | The query of the address, for redirects of old addresses with one.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.
  result = api_instance.view_resolve(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ViewApi->view_resolve: #{e}"
end
```

#### Using the view_resolve_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ViewResolution>, Integer, Hash)> view_resolve_with_http_info(opts)

```ruby
begin
  # The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.
  data, status_code, headers = api_instance.view_resolve_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ViewResolution>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ViewApi->view_resolve_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page. | [optional] |
| **node_id** | **Integer** | A location instead of a path. | [optional] |
| **view_mode** | **String** | The view mode (full, line, embed ...); default full, or the mode a path content/view/&lt;mode&gt;/&lt;id&gt; names. | [optional] |
| **query** | **String** | The query of the address, for redirects of old addresses with one. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ViewResolution**](ViewResolution.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

