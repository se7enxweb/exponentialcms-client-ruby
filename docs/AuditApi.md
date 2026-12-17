# ExponentialCMS::AuditApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**audit_chains**](AuditApi.md#audit_chains) | **GET** /audit/chains | The state of the hash chain of each channel the requester may read. |
| [**audit_event**](AuditApi.md#audit_event) | **GET** /audit/events/{id} | One audit event. |
| [**audit_events**](AuditApi.md#audit_events) | **GET** /audit/events | Audit events, newest first, with the filters of the audit console. |


## audit_chains

> <AuditChains> audit_chains(opts)

The state of the hash chain of each channel the requester may read.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AuditApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The state of the hash chain of each channel the requester may read.
  result = api_instance.audit_chains(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AuditApi->audit_chains: #{e}"
end
```

#### Using the audit_chains_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AuditChains>, Integer, Hash)> audit_chains_with_http_info(opts)

```ruby
begin
  # The state of the hash chain of each channel the requester may read.
  data, status_code, headers = api_instance.audit_chains_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AuditChains>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AuditApi->audit_chains_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AuditChains**](AuditChains.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## audit_event

> <AuditEvent> audit_event(id, opts)

One audit event.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AuditApi.new
id = 'id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One audit event.
  result = api_instance.audit_event(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AuditApi->audit_event: #{e}"
end
```

#### Using the audit_event_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AuditEvent>, Integer, Hash)> audit_event_with_http_info(id, opts)

```ruby
begin
  # One audit event.
  data, status_code, headers = api_instance.audit_event_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AuditEvent>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AuditApi->audit_event_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AuditEvent**](AuditEvent.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## audit_events

> <AuditEvents> audit_events(opts)

Audit events, newest first, with the filters of the audit console.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AuditApi.new
opts = {
  channel: 'channel_example', # String | 
  name: 'name_example', # String | 
  user: 'user_example', # String | 
  login: 'login_example', # String | 
  object: 'object_example', # String | 
  target: 'target_example', # String | 
  result: 'result_example', # String | 
  severity: 'severity_example', # String | 
  request: 'request_example', # String | 
  from: 'from_example', # String | 
  to: 'to_example', # String | 
  q: 'q_example', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Audit events, newest first, with the filters of the audit console.
  result = api_instance.audit_events(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AuditApi->audit_events: #{e}"
end
```

#### Using the audit_events_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AuditEvents>, Integer, Hash)> audit_events_with_http_info(opts)

```ruby
begin
  # Audit events, newest first, with the filters of the audit console.
  data, status_code, headers = api_instance.audit_events_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AuditEvents>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AuditApi->audit_events_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **channel** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **user** | **String** |  | [optional] |
| **login** | **String** |  | [optional] |
| **object** | **String** |  | [optional] |
| **target** | **String** |  | [optional] |
| **result** | **String** |  | [optional] |
| **severity** | **String** |  | [optional] |
| **request** | **String** |  | [optional] |
| **from** | **String** |  | [optional] |
| **to** | **String** |  | [optional] |
| **q** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AuditEvents**](AuditEvents.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

