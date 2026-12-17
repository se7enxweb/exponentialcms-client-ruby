# ExponentialCMS::EventsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**events_feed**](EventsApi.md#events_feed) | **GET** /events/feed | The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end. |
| [**events_kinds**](EventsApi.md#events_kinds) | **GET** /events/kinds | The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages. |


## events_feed

> <EventsFeed> events_feed(opts)

The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EventsApi.new
opts = {
  after: 'after_example', # String | The position of an earlier answer.
  events: ['inner_example'], # Array<String> | The kinds; none: the content kinds. Explicit and package kinds only by name.
  classes: ['inner_example'], # Array<String> | 
  subtree_id: 56, # Integer | Only content at or below this node.
  limit: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.
  result = api_instance.events_feed(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EventsApi->events_feed: #{e}"
end
```

#### Using the events_feed_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventsFeed>, Integer, Hash)> events_feed_with_http_info(opts)

```ruby
begin
  # The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.
  data, status_code, headers = api_instance.events_feed_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventsFeed>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EventsApi->events_feed_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **after** | **String** | The position of an earlier answer. | [optional] |
| **events** | [**Array&lt;String&gt;**](String.md) | The kinds; none: the content kinds. Explicit and package kinds only by name. | [optional] |
| **classes** | [**Array&lt;String&gt;**](String.md) |  | [optional] |
| **subtree_id** | **Integer** | Only content at or below this node. | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EventsFeed**](EventsFeed.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## events_kinds

> <EventsKinds> events_kinds(opts)

The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EventsApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.
  result = api_instance.events_kinds(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EventsApi->events_kinds: #{e}"
end
```

#### Using the events_kinds_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EventsKinds>, Integer, Hash)> events_kinds_with_http_info(opts)

```ruby
begin
  # The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.
  data, status_code, headers = api_instance.events_kinds_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EventsKinds>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EventsApi->events_kinds_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EventsKinds**](EventsKinds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

