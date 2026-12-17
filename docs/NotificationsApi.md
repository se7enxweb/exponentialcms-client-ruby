# ExponentialCMS::NotificationsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**notifications_dismiss**](NotificationsApi.md#notifications_dismiss) | **DELETE** /notifications/notifications/{id} | Removes a notification of the requester. |
| [**notifications_get**](NotificationsApi.md#notifications_get) | **GET** /notifications/notifications/{id} | One notification of the requester. |
| [**notifications_list**](NotificationsApi.md#notifications_list) | **GET** /notifications/notifications | The requester&#39;s notifications, newest first. |
| [**notifications_mark_all_read**](NotificationsApi.md#notifications_mark_all_read) | **POST** /notifications/read-all | Marks every unread notification of the requester read, optionally of one type or source. |
| [**notifications_mark_read**](NotificationsApi.md#notifications_mark_read) | **POST** /notifications/notifications/{id}/read | Marks a notification read (or, with read false, unread again). |
| [**notifications_preferences**](NotificationsApi.md#notifications_preferences) | **GET** /notifications/preferences | The requester&#39;s own channels per notification type: which channels the site sends each type to and which are on. |
| [**notifications_preferences_set**](NotificationsApi.md#notifications_preferences_set) | **PUT** /notifications/preferences | Switches a channel of a notification type on or off for the requester&#39;s own account; never the system channel, never a channel the site does not send the type to. |
| [**notifications_types**](NotificationsApi.md#notifications_types) | **GET** /notifications/types | The notification types of the installation and the channels each goes to here. |
| [**notifications_unread_count**](NotificationsApi.md#notifications_unread_count) | **GET** /notifications/unread-count | How many notifications of the requester are unread. |


## notifications_dismiss

> <NotificationsChanged> notifications_dismiss(id)

Removes a notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
id = 56 # Integer | 

begin
  # Removes a notification of the requester.
  result = api_instance.notifications_dismiss(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_dismiss: #{e}"
end
```

#### Using the notifications_dismiss_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsChanged>, Integer, Hash)> notifications_dismiss_with_http_info(id)

```ruby
begin
  # Removes a notification of the requester.
  data, status_code, headers = api_instance.notifications_dismiss_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsChanged>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_dismiss_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**NotificationsChanged**](NotificationsChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## notifications_get

> <NotificationsNotification> notifications_get(id, opts)

One notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One notification of the requester.
  result = api_instance.notifications_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_get: #{e}"
end
```

#### Using the notifications_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsNotification>, Integer, Hash)> notifications_get_with_http_info(id, opts)

```ruby
begin
  # One notification of the requester.
  data, status_code, headers = api_instance.notifications_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsNotification>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**NotificationsNotification**](NotificationsNotification.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## notifications_list

> <NotificationsPage> notifications_list(opts)

The requester's notifications, newest first.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
opts = {
  type: 'type_example', # String | A notification type, <source>.<event> (search.saved_matched ...).
  source: 'source_example', # String | 
  state: 'all', # String | 
  from: 'from_example', # String | A day (YYYY-MM-DD), inclusive.
  to: 'to_example', # String | A day (YYYY-MM-DD), inclusive.
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The requester's notifications, newest first.
  result = api_instance.notifications_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_list: #{e}"
end
```

#### Using the notifications_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsPage>, Integer, Hash)> notifications_list_with_http_info(opts)

```ruby
begin
  # The requester's notifications, newest first.
  data, status_code, headers = api_instance.notifications_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsPage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | A notification type, &lt;source&gt;.&lt;event&gt; (search.saved_matched ...). | [optional] |
| **source** | **String** |  | [optional] |
| **state** | **String** |  | [optional][default to &#39;all&#39;] |
| **from** | **String** | A day (YYYY-MM-DD), inclusive. | [optional] |
| **to** | **String** | A day (YYYY-MM-DD), inclusive. | [optional] |
| **limit** | **Integer** |  | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**NotificationsPage**](NotificationsPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## notifications_mark_all_read

> <NotificationsChanged> notifications_mark_all_read(opts)

Marks every unread notification of the requester read, optionally of one type or source.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
opts = {
  notifications_mark_all_read_request: ExponentialCMS::NotificationsMarkAllReadRequest.new # NotificationsMarkAllReadRequest | 
}

begin
  # Marks every unread notification of the requester read, optionally of one type or source.
  result = api_instance.notifications_mark_all_read(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_mark_all_read: #{e}"
end
```

#### Using the notifications_mark_all_read_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsChanged>, Integer, Hash)> notifications_mark_all_read_with_http_info(opts)

```ruby
begin
  # Marks every unread notification of the requester read, optionally of one type or source.
  data, status_code, headers = api_instance.notifications_mark_all_read_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsChanged>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_mark_all_read_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **notifications_mark_all_read_request** | [**NotificationsMarkAllReadRequest**](NotificationsMarkAllReadRequest.md) |  | [optional] |

### Return type

[**NotificationsChanged**](NotificationsChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## notifications_mark_read

> <NotificationsNotification> notifications_mark_read(id, opts)

Marks a notification read (or, with read false, unread again).

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
id = 56 # Integer | 
opts = {
  notifications_mark_read_request: ExponentialCMS::NotificationsMarkReadRequest.new # NotificationsMarkReadRequest | 
}

begin
  # Marks a notification read (or, with read false, unread again).
  result = api_instance.notifications_mark_read(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_mark_read: #{e}"
end
```

#### Using the notifications_mark_read_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsNotification>, Integer, Hash)> notifications_mark_read_with_http_info(id, opts)

```ruby
begin
  # Marks a notification read (or, with read false, unread again).
  data, status_code, headers = api_instance.notifications_mark_read_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsNotification>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_mark_read_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **notifications_mark_read_request** | [**NotificationsMarkReadRequest**](NotificationsMarkReadRequest.md) |  | [optional] |

### Return type

[**NotificationsNotification**](NotificationsNotification.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## notifications_preferences

> <NotificationsPreferences> notifications_preferences(opts)

The requester's own channels per notification type: which channels the site sends each type to and which are on.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The requester's own channels per notification type: which channels the site sends each type to and which are on.
  result = api_instance.notifications_preferences(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_preferences: #{e}"
end
```

#### Using the notifications_preferences_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsPreferences>, Integer, Hash)> notifications_preferences_with_http_info(opts)

```ruby
begin
  # The requester's own channels per notification type: which channels the site sends each type to and which are on.
  data, status_code, headers = api_instance.notifications_preferences_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsPreferences>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_preferences_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**NotificationsPreferences**](NotificationsPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## notifications_preferences_set

> <NotificationsTypePreference> notifications_preferences_set(notifications_preferences_set_request)

Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
notifications_preferences_set_request = ExponentialCMS::NotificationsPreferencesSetRequest.new({type: 'type_example', channel: 'channel_example', enabled: false}) # NotificationsPreferencesSetRequest | 

begin
  # Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.
  result = api_instance.notifications_preferences_set(notifications_preferences_set_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_preferences_set: #{e}"
end
```

#### Using the notifications_preferences_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsTypePreference>, Integer, Hash)> notifications_preferences_set_with_http_info(notifications_preferences_set_request)

```ruby
begin
  # Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.
  data, status_code, headers = api_instance.notifications_preferences_set_with_http_info(notifications_preferences_set_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsTypePreference>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_preferences_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **notifications_preferences_set_request** | [**NotificationsPreferencesSetRequest**](NotificationsPreferencesSetRequest.md) |  |  |

### Return type

[**NotificationsTypePreference**](NotificationsTypePreference.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## notifications_types

> <NotificationsTypes> notifications_types(opts)

The notification types of the installation and the channels each goes to here.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The notification types of the installation and the channels each goes to here.
  result = api_instance.notifications_types(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_types: #{e}"
end
```

#### Using the notifications_types_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsTypes>, Integer, Hash)> notifications_types_with_http_info(opts)

```ruby
begin
  # The notification types of the installation and the channels each goes to here.
  data, status_code, headers = api_instance.notifications_types_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsTypes>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_types_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**NotificationsTypes**](NotificationsTypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## notifications_unread_count

> <NotificationsCount> notifications_unread_count(opts)

How many notifications of the requester are unread.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::NotificationsApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # How many notifications of the requester are unread.
  result = api_instance.notifications_unread_count(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_unread_count: #{e}"
end
```

#### Using the notifications_unread_count_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<NotificationsCount>, Integer, Hash)> notifications_unread_count_with_http_info(opts)

```ruby
begin
  # How many notifications of the requester are unread.
  data, status_code, headers = api_instance.notifications_unread_count_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <NotificationsCount>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling NotificationsApi->notifications_unread_count_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**NotificationsCount**](NotificationsCount.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

