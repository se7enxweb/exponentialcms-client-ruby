# ExponentialCMS::MailpreferencesApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**mailpreferences_get**](MailpreferencesApi.md#mailpreferences_get) | **GET** /mailpreferences/preferences | The person&#39;s mail categories with their state and frequency. |
| [**mailpreferences_request_link**](MailpreferencesApi.md#mailpreferences_request_link) | **POST** /mailpreferences/link | Sends a link to the preferences to an address; the answer is the same for every address. |
| [**mailpreferences_set**](MailpreferencesApi.md#mailpreferences_set) | **POST** /mailpreferences/preferences | Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail. |
| [**mailpreferences_unsubscribe_all**](MailpreferencesApi.md#mailpreferences_unsubscribe_all) | **POST** /mailpreferences/unsubscribe | No optional mail any more: the master switch off and the address on the suppression list. |


## mailpreferences_get

> <MailpreferencesPreferences> mailpreferences_get(opts)

The person's mail categories with their state and frequency.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MailpreferencesApi.new
opts = {
  token: 'token_example', # String | The token of a link from a mail, for a person who is not signed in.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The person's mail categories with their state and frequency.
  result = api_instance.mailpreferences_get(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_get: #{e}"
end
```

#### Using the mailpreferences_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MailpreferencesPreferences>, Integer, Hash)> mailpreferences_get_with_http_info(opts)

```ruby
begin
  # The person's mail categories with their state and frequency.
  data, status_code, headers = api_instance.mailpreferences_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MailpreferencesPreferences>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **token** | **String** | The token of a link from a mail, for a person who is not signed in. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## mailpreferences_request_link

> <MailpreferencesLink> mailpreferences_request_link(mailpreferences_request_link_request)

Sends a link to the preferences to an address; the answer is the same for every address.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MailpreferencesApi.new
mailpreferences_request_link_request = ExponentialCMS::MailpreferencesRequestLinkRequest.new({email: 'email_example'}) # MailpreferencesRequestLinkRequest | 

begin
  # Sends a link to the preferences to an address; the answer is the same for every address.
  result = api_instance.mailpreferences_request_link(mailpreferences_request_link_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_request_link: #{e}"
end
```

#### Using the mailpreferences_request_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MailpreferencesLink>, Integer, Hash)> mailpreferences_request_link_with_http_info(mailpreferences_request_link_request)

```ruby
begin
  # Sends a link to the preferences to an address; the answer is the same for every address.
  data, status_code, headers = api_instance.mailpreferences_request_link_with_http_info(mailpreferences_request_link_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MailpreferencesLink>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_request_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mailpreferences_request_link_request** | [**MailpreferencesRequestLinkRequest**](MailpreferencesRequestLinkRequest.md) |  |  |

### Return type

[**MailpreferencesLink**](MailpreferencesLink.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## mailpreferences_set

> <MailpreferencesPreferences> mailpreferences_set(opts)

Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MailpreferencesApi.new
opts = {
  mailpreferences_set_request: ExponentialCMS::MailpreferencesSetRequest.new # MailpreferencesSetRequest | 
}

begin
  # Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
  result = api_instance.mailpreferences_set(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_set: #{e}"
end
```

#### Using the mailpreferences_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MailpreferencesPreferences>, Integer, Hash)> mailpreferences_set_with_http_info(opts)

```ruby
begin
  # Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
  data, status_code, headers = api_instance.mailpreferences_set_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MailpreferencesPreferences>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mailpreferences_set_request** | [**MailpreferencesSetRequest**](MailpreferencesSetRequest.md) |  | [optional] |

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## mailpreferences_unsubscribe_all

> <MailpreferencesPreferences> mailpreferences_unsubscribe_all(opts)

No optional mail any more: the master switch off and the address on the suppression list.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MailpreferencesApi.new
opts = {
  mailpreferences_unsubscribe_all_request: ExponentialCMS::MailpreferencesUnsubscribeAllRequest.new # MailpreferencesUnsubscribeAllRequest | 
}

begin
  # No optional mail any more: the master switch off and the address on the suppression list.
  result = api_instance.mailpreferences_unsubscribe_all(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_unsubscribe_all: #{e}"
end
```

#### Using the mailpreferences_unsubscribe_all_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MailpreferencesPreferences>, Integer, Hash)> mailpreferences_unsubscribe_all_with_http_info(opts)

```ruby
begin
  # No optional mail any more: the master switch off and the address on the suppression list.
  data, status_code, headers = api_instance.mailpreferences_unsubscribe_all_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MailpreferencesPreferences>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MailpreferencesApi->mailpreferences_unsubscribe_all_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mailpreferences_unsubscribe_all_request** | [**MailpreferencesUnsubscribeAllRequest**](MailpreferencesUnsubscribeAllRequest.md) |  | [optional] |

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

