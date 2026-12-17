# ExponentialCMS::WorkflowsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**workflows_get**](WorkflowsApi.md#workflows_get) | **GET** /workflows/definitions/{id} | One workflow with its events in order and the triggers that start it. |
| [**workflows_list**](WorkflowsApi.md#workflows_list) | **GET** /workflows/definitions | The workflows, by name, with their groups and how many events each has. |
| [**workflows_process**](WorkflowsApi.md#workflows_process) | **GET** /workflows/processes/{id} | One workflow process and what it waits for. |
| [**workflows_processes**](WorkflowsApi.md#workflows_processes) | **GET** /workflows/processes | The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list. |
| [**workflows_processes_cancel**](WorkflowsApi.md#workflows_processes_cancel) | **POST** /workflows/processes/{id}/cancel | Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published. |
| [**workflows_triggers**](WorkflowsApi.md#workflows_triggers) | **GET** /workflows/triggers | Every trigger: the operation, before or after it, in words, and the workflow it starts. |


## workflows_get

> <WorkflowsDetail> workflows_get(id, opts)

One workflow with its events in order and the triggers that start it.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WorkflowsApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One workflow with its events in order and the triggers that start it.
  result = api_instance.workflows_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_get: #{e}"
end
```

#### Using the workflows_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WorkflowsDetail>, Integer, Hash)> workflows_get_with_http_info(id, opts)

```ruby
begin
  # One workflow with its events in order and the triggers that start it.
  data, status_code, headers = api_instance.workflows_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WorkflowsDetail>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WorkflowsDetail**](WorkflowsDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## workflows_list

> <WorkflowsList> workflows_list(opts)

The workflows, by name, with their groups and how many events each has.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WorkflowsApi.new
opts = {
  group_id: 56, # Integer | Only the workflows of this group.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The workflows, by name, with their groups and how many events each has.
  result = api_instance.workflows_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_list: #{e}"
end
```

#### Using the workflows_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WorkflowsList>, Integer, Hash)> workflows_list_with_http_info(opts)

```ruby
begin
  # The workflows, by name, with their groups and how many events each has.
  data, status_code, headers = api_instance.workflows_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WorkflowsList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **group_id** | **Integer** | Only the workflows of this group. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WorkflowsList**](WorkflowsList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## workflows_process

> <WorkflowsProcess> workflows_process(id, opts)

One workflow process and what it waits for.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WorkflowsApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One workflow process and what it waits for.
  result = api_instance.workflows_process(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_process: #{e}"
end
```

#### Using the workflows_process_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WorkflowsProcess>, Integer, Hash)> workflows_process_with_http_info(id, opts)

```ruby
begin
  # One workflow process and what it waits for.
  data, status_code, headers = api_instance.workflows_process_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WorkflowsProcess>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_process_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WorkflowsProcess**](WorkflowsProcess.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## workflows_processes

> <WorkflowsProcesses> workflows_processes(opts)

The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WorkflowsApi.new
opts = {
  status: 'waiting', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.
  result = api_instance.workflows_processes(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_processes: #{e}"
end
```

#### Using the workflows_processes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WorkflowsProcesses>, Integer, Hash)> workflows_processes_with_http_info(opts)

```ruby
begin
  # The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.
  data, status_code, headers = api_instance.workflows_processes_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WorkflowsProcesses>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_processes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional][default to &#39;waiting&#39;] |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WorkflowsProcesses**](WorkflowsProcesses.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## workflows_processes_cancel

> <WorkflowsCancelled> workflows_processes_cancel(id)

Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WorkflowsApi.new
id = 56 # Integer | 

begin
  # Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.
  result = api_instance.workflows_processes_cancel(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_processes_cancel: #{e}"
end
```

#### Using the workflows_processes_cancel_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WorkflowsCancelled>, Integer, Hash)> workflows_processes_cancel_with_http_info(id)

```ruby
begin
  # Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.
  data, status_code, headers = api_instance.workflows_processes_cancel_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WorkflowsCancelled>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_processes_cancel_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**WorkflowsCancelled**](WorkflowsCancelled.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## workflows_triggers

> <WorkflowsTriggers> workflows_triggers(opts)

Every trigger: the operation, before or after it, in words, and the workflow it starts.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::WorkflowsApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Every trigger: the operation, before or after it, in words, and the workflow it starts.
  result = api_instance.workflows_triggers(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_triggers: #{e}"
end
```

#### Using the workflows_triggers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WorkflowsTriggers>, Integer, Hash)> workflows_triggers_with_http_info(opts)

```ruby
begin
  # Every trigger: the operation, before or after it, in words, and the workflow it starts.
  data, status_code, headers = api_instance.workflows_triggers_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WorkflowsTriggers>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling WorkflowsApi->workflows_triggers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**WorkflowsTriggers**](WorkflowsTriggers.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

