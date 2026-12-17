# ExponentialCMS::I18nApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**i18n_coverage**](I18nApi.md#i18n_coverage) | **GET** /i18n/coverage | How many content items of a subtree are translated, per language. |
| [**i18n_languages**](I18nApi.md#i18n_languages) | **GET** /i18n/languages | The languages of the siteaccess in fallback order, and every content language. |
| [**i18n_status**](I18nApi.md#i18n_status) | **GET** /i18n/status/{contentId} | The translations of a content item: present, outdated against the main language, missing. |


## i18n_coverage

> <I18nCoverage> i18n_coverage(opts)

How many content items of a subtree are translated, per language.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::I18nApi.new
opts = {
  subtree: 56, # Integer | A node id (default 2, the content root).
  all: true, # Boolean | Every content language, not only those of the siteaccess.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # How many content items of a subtree are translated, per language.
  result = api_instance.i18n_coverage(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling I18nApi->i18n_coverage: #{e}"
end
```

#### Using the i18n_coverage_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<I18nCoverage>, Integer, Hash)> i18n_coverage_with_http_info(opts)

```ruby
begin
  # How many content items of a subtree are translated, per language.
  data, status_code, headers = api_instance.i18n_coverage_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <I18nCoverage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling I18nApi->i18n_coverage_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subtree** | **Integer** | A node id (default 2, the content root). | [optional][default to 2] |
| **all** | **Boolean** | Every content language, not only those of the siteaccess. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**I18nCoverage**](I18nCoverage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## i18n_languages

> <I18nLanguages> i18n_languages(opts)

The languages of the siteaccess in fallback order, and every content language.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::I18nApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The languages of the siteaccess in fallback order, and every content language.
  result = api_instance.i18n_languages(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling I18nApi->i18n_languages: #{e}"
end
```

#### Using the i18n_languages_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<I18nLanguages>, Integer, Hash)> i18n_languages_with_http_info(opts)

```ruby
begin
  # The languages of the siteaccess in fallback order, and every content language.
  data, status_code, headers = api_instance.i18n_languages_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <I18nLanguages>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling I18nApi->i18n_languages_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**I18nLanguages**](I18nLanguages.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## i18n_status

> <I18nStatus> i18n_status(content_id, opts)

The translations of a content item: present, outdated against the main language, missing.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::I18nApi.new
content_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The translations of a content item: present, outdated against the main language, missing.
  result = api_instance.i18n_status(content_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling I18nApi->i18n_status: #{e}"
end
```

#### Using the i18n_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<I18nStatus>, Integer, Hash)> i18n_status_with_http_info(content_id, opts)

```ruby
begin
  # The translations of a content item: present, outdated against the main language, missing.
  data, status_code, headers = api_instance.i18n_status_with_http_info(content_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <I18nStatus>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling I18nApi->i18n_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**I18nStatus**](I18nStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

