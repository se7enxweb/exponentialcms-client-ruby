# ExponentialCMS::WebhooksApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**webhooks_create**](WebhooksApi.md#webhooks_create) | **POST** /webhooks/endpoints | Adds an end point, kept in the database, as Setup &gt; GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again. |
| [**webhooks_delete**](WebhooksApi.md#webhooks_delete) | **DELETE** /webhooks/endpoints/{name} | Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run. |
| [**webhooks_deliveries**](WebhooksApi.md#webhooks_deliveries) | **GET** /webhooks/deliveries | The delivery log, newest first, by end point and result. |
| [**webhooks_event_kinds**](WebhooksApi.md#webhooks_event_kinds) | **GET** /webhooks/event-kinds | Every event kind an end point can ask for: content, explicit, test and package kinds. |
| [**webhooks_get**](WebhooksApi.md#webhooks_get) | **GET** /webhooks/endpoints/{name} | One webhook end point. |
| [**webhooks_list**](WebhooksApi.md#webhooks_list) | **GET** /webhooks/endpoints | The webhook end points with their state, waiting and failed deliveries. |
| [**webhooks_replay**](WebhooksApi.md#webhooks_replay) | **POST** /webhooks/deliveries/replay | Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient. |
| [**webhooks_secret_rotate**](WebhooksApi.md#webhooks_secret_rotate) | **POST** /webhooks/endpoints/{name}/secret | Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it. |
| [**webhooks_test**](WebhooksApi.md#webhooks_test) | **POST** /webhooks/endpoints/{name}/test | Send a signed ping to an end point now and answer what the receiver said. |
| [**webhooks_update**](WebhooksApi.md#webhooks_update) | **PATCH** /webhooks/endpoints/{name} | Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it). |


## webhooks_create

> <WebhooksSaved> webhooks_create(webhooks_create_request)

Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
webhooks_create_request = ExponentialCMS::WebhooksCreateRequest.new({name: 'name_example', url: 'url_example'}) # WebhooksCreateRequest | 

begin
  # Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
  result = api_instance.webhooks_create(webhooks_create_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_create: #{e}"
end
```

#### Using the webhooks_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksSaved>, Integer, Hash)> webhooks_create_with_http_info(webhooks_create_request)

```ruby
begin
  # Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
  data, status_code, headers = api_instance.webhooks_create_with_http_info(webhooks_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksSaved>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhooks_create_request** | [**WebhooksCreateRequest**](WebhooksCreateRequest.md) |  |  |

### Return type

[**WebhooksSaved**](WebhooksSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## webhooks_delete

> <WebhooksDeleted> webhooks_delete(name)

Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
name = 'name_example' # String | 

begin
  # Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
  result = api_instance.webhooks_delete(name)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_delete: #{e}"
end
```

#### Using the webhooks_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksDeleted>, Integer, Hash)> webhooks_delete_with_http_info(name)

```ruby
begin
  # Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
  data, status_code, headers = api_instance.webhooks_delete_with_http_info(name)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksDeleted>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |

### Return type

[**WebhooksDeleted**](WebhooksDeleted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_deliveries

> <WebhooksDeliveries> webhooks_deliveries(opts)

The delivery log, newest first, by end point and result.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
opts = {
  endpoint: 'endpoint_example', # String | 
  result: 'sent', # String | 
  limit: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The delivery log, newest first, by end point and result.
  result = api_instance.webhooks_deliveries(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_deliveries: #{e}"
end
```

#### Using the webhooks_deliveries_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksDeliveries>, Integer, Hash)> webhooks_deliveries_with_http_info(opts)

```ruby
begin
  # The delivery log, newest first, by end point and result.
  data, status_code, headers = api_instance.webhooks_deliveries_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksDeliveries>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_deliveries_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **endpoint** | **String** |  | [optional] |
| **result** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WebhooksDeliveries**](WebhooksDeliveries.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_event_kinds

> <WebhooksEventKinds> webhooks_event_kinds(opts)

Every event kind an end point can ask for: content, explicit, test and package kinds.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Every event kind an end point can ask for: content, explicit, test and package kinds.
  result = api_instance.webhooks_event_kinds(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_event_kinds: #{e}"
end
```

#### Using the webhooks_event_kinds_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksEventKinds>, Integer, Hash)> webhooks_event_kinds_with_http_info(opts)

```ruby
begin
  # Every event kind an end point can ask for: content, explicit, test and package kinds.
  data, status_code, headers = api_instance.webhooks_event_kinds_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksEventKinds>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_event_kinds_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WebhooksEventKinds**](WebhooksEventKinds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_get

> <WebhooksEndpoint> webhooks_get(name, opts)

One webhook end point.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
name = 'name_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One webhook end point.
  result = api_instance.webhooks_get(name, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_get: #{e}"
end
```

#### Using the webhooks_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksEndpoint>, Integer, Hash)> webhooks_get_with_http_info(name, opts)

```ruby
begin
  # One webhook end point.
  data, status_code, headers = api_instance.webhooks_get_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksEndpoint>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WebhooksEndpoint**](WebhooksEndpoint.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_list

> <WebhooksEndpoints> webhooks_list(opts)

The webhook end points with their state, waiting and failed deliveries.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The webhook end points with their state, waiting and failed deliveries.
  result = api_instance.webhooks_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_list: #{e}"
end
```

#### Using the webhooks_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksEndpoints>, Integer, Hash)> webhooks_list_with_http_info(opts)

```ruby
begin
  # The webhook end points with their state, waiting and failed deliveries.
  data, status_code, headers = api_instance.webhooks_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksEndpoints>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WebhooksEndpoints**](WebhooksEndpoints.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_replay

> <WebhooksReplay> webhooks_replay(opts)

Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
opts = {
  webhooks_replay_request: ExponentialCMS::WebhooksReplayRequest.new # WebhooksReplayRequest | 
}

begin
  # Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
  result = api_instance.webhooks_replay(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_replay: #{e}"
end
```

#### Using the webhooks_replay_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksReplay>, Integer, Hash)> webhooks_replay_with_http_info(opts)

```ruby
begin
  # Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
  data, status_code, headers = api_instance.webhooks_replay_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksReplay>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_replay_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhooks_replay_request** | [**WebhooksReplayRequest**](WebhooksReplayRequest.md) |  | [optional] |

### Return type

[**WebhooksReplay**](WebhooksReplay.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## webhooks_secret_rotate

> <WebhooksSecret> webhooks_secret_rotate(name, opts)

Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
name = 'name_example' # String | 
opts = {
  webhooks_secret_rotate_request: ExponentialCMS::WebhooksSecretRotateRequest.new # WebhooksSecretRotateRequest | 
}

begin
  # Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
  result = api_instance.webhooks_secret_rotate(name, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_secret_rotate: #{e}"
end
```

#### Using the webhooks_secret_rotate_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksSecret>, Integer, Hash)> webhooks_secret_rotate_with_http_info(name, opts)

```ruby
begin
  # Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
  data, status_code, headers = api_instance.webhooks_secret_rotate_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksSecret>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_secret_rotate_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **webhooks_secret_rotate_request** | [**WebhooksSecretRotateRequest**](WebhooksSecretRotateRequest.md) |  | [optional] |

### Return type

[**WebhooksSecret**](WebhooksSecret.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## webhooks_test

> <WebhooksTestResult> webhooks_test(name)

Send a signed ping to an end point now and answer what the receiver said.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
name = 'name_example' # String | 

begin
  # Send a signed ping to an end point now and answer what the receiver said.
  result = api_instance.webhooks_test(name)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_test: #{e}"
end
```

#### Using the webhooks_test_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksTestResult>, Integer, Hash)> webhooks_test_with_http_info(name)

```ruby
begin
  # Send a signed ping to an end point now and answer what the receiver said.
  data, status_code, headers = api_instance.webhooks_test_with_http_info(name)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksTestResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_test_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |

### Return type

[**WebhooksTestResult**](WebhooksTestResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## webhooks_update

> <WebhooksSaved> webhooks_update(name, opts)

Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WebhooksApi.new
name = 'name_example' # String | 
opts = {
  webhooks_update_request: ExponentialCMS::WebhooksUpdateRequest.new # WebhooksUpdateRequest | 
}

begin
  # Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).
  result = api_instance.webhooks_update(name, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_update: #{e}"
end
```

#### Using the webhooks_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebhooksSaved>, Integer, Hash)> webhooks_update_with_http_info(name, opts)

```ruby
begin
  # Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).
  data, status_code, headers = api_instance.webhooks_update_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebhooksSaved>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WebhooksApi->webhooks_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **webhooks_update_request** | [**WebhooksUpdateRequest**](WebhooksUpdateRequest.md) |  | [optional] |

### Return type

[**WebhooksSaved**](WebhooksSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

