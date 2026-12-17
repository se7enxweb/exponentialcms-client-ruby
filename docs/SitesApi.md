# ExponentialCMS::SitesApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**sites_config**](SitesApi.md#sites_config) | **GET** /sites/sites/{name}/config | The reviewed settings of a siteaccess that ExposedSettingList[] opens. |
| [**sites_list**](SitesApi.md#sites_list) | **GET** /sites/sites | The siteaccesses the requester may see. |
| [**sites_site**](SitesApi.md#sites_site) | **GET** /sites/sites/{name} | One siteaccess: languages, root node, design, address. |


## sites_config

> <SitesConfig> sites_config(name, opts)

The reviewed settings of a siteaccess that ExposedSettingList[] opens.

Optional: part of the feature set sites; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SitesApi.new
name = 'name_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The reviewed settings of a siteaccess that ExposedSettingList[] opens.
  result = api_instance.sites_config(name, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SitesApi->sites_config: #{e}"
end
```

#### Using the sites_config_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SitesConfig>, Integer, Hash)> sites_config_with_http_info(name, opts)

```ruby
begin
  # The reviewed settings of a siteaccess that ExposedSettingList[] opens.
  data, status_code, headers = api_instance.sites_config_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SitesConfig>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SitesApi->sites_config_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SitesConfig**](SitesConfig.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## sites_list

> <SitesSites> sites_list(opts)

The siteaccesses the requester may see.

Optional: part of the feature set sites; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SitesApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The siteaccesses the requester may see.
  result = api_instance.sites_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SitesApi->sites_list: #{e}"
end
```

#### Using the sites_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SitesSites>, Integer, Hash)> sites_list_with_http_info(opts)

```ruby
begin
  # The siteaccesses the requester may see.
  data, status_code, headers = api_instance.sites_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SitesSites>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SitesApi->sites_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SitesSites**](SitesSites.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## sites_site

> <SitesSite> sites_site(name, opts)

One siteaccess: languages, root node, design, address.

Optional: part of the feature set sites; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SitesApi.new
name = 'name_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One siteaccess: languages, root node, design, address.
  result = api_instance.sites_site(name, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SitesApi->sites_site: #{e}"
end
```

#### Using the sites_site_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SitesSite>, Integer, Hash)> sites_site_with_http_info(name, opts)

```ruby
begin
  # One siteaccess: languages, root node, design, address.
  data, status_code, headers = api_instance.sites_site_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SitesSite>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SitesApi->sites_site_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SitesSite**](SitesSite.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

