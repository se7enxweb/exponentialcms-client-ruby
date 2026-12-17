# ExponentialCMS::BulkApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**bulk_content_job_types**](BulkApi.md#bulk_content_job_types) | **GET** /bulk/content-job-types | The content job types the API may start, with their parameters. |
| [**bulk_content_jobs_cancel**](BulkApi.md#bulk_content_jobs_cancel) | **POST** /bulk/content-jobs/{id}/cancel | Cancels a content job: a queued or failed one at once, a running one after its current batch. |
| [**bulk_content_jobs_download**](BulkApi.md#bulk_content_jobs_download) | **GET** /bulk/content-jobs/{id}/download | A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs. |
| [**bulk_content_jobs_get**](BulkApi.md#bulk_content_jobs_get) | **GET** /bulk/content-jobs/{id} | One content job with its progress and result. |
| [**bulk_content_jobs_list**](BulkApi.md#bulk_content_jobs_list) | **GET** /bulk/content-jobs | Content jobs, newest first: the requester&#39;s own, or everybody&#39;s with content/jobs. |
| [**bulk_content_jobs_start**](BulkApi.md#bulk_content_jobs_start) | **POST** /bulk/content-jobs | Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker. |


## bulk_content_job_types

> <BulkContentJobTypes> bulk_content_job_types(opts)

The content job types the API may start, with their parameters.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BulkApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The content job types the API may start, with their parameters.
  result = api_instance.bulk_content_job_types(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_job_types: #{e}"
end
```

#### Using the bulk_content_job_types_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BulkContentJobTypes>, Integer, Hash)> bulk_content_job_types_with_http_info(opts)

```ruby
begin
  # The content job types the API may start, with their parameters.
  data, status_code, headers = api_instance.bulk_content_job_types_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BulkContentJobTypes>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_job_types_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**BulkContentJobTypes**](BulkContentJobTypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## bulk_content_jobs_cancel

> <BulkContentJob> bulk_content_jobs_cancel(id)

Cancels a content job: a queued or failed one at once, a running one after its current batch.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BulkApi.new
id = 'id_example' # String | 

begin
  # Cancels a content job: a queued or failed one at once, a running one after its current batch.
  result = api_instance.bulk_content_jobs_cancel(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_cancel: #{e}"
end
```

#### Using the bulk_content_jobs_cancel_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BulkContentJob>, Integer, Hash)> bulk_content_jobs_cancel_with_http_info(id)

```ruby
begin
  # Cancels a content job: a queued or failed one at once, a running one after its current batch.
  data, status_code, headers = api_instance.bulk_content_jobs_cancel_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BulkContentJob>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_cancel_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**BulkContentJob**](BulkContentJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## bulk_content_jobs_download

> <BulkContentJobDownload> bulk_content_jobs_download(id, opts)

A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BulkApi.new
id = 'id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.
  result = api_instance.bulk_content_jobs_download(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_download: #{e}"
end
```

#### Using the bulk_content_jobs_download_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BulkContentJobDownload>, Integer, Hash)> bulk_content_jobs_download_with_http_info(id, opts)

```ruby
begin
  # A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.
  data, status_code, headers = api_instance.bulk_content_jobs_download_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BulkContentJobDownload>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_download_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**BulkContentJobDownload**](BulkContentJobDownload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## bulk_content_jobs_get

> <BulkContentJob> bulk_content_jobs_get(id, opts)

One content job with its progress and result.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BulkApi.new
id = 'id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One content job with its progress and result.
  result = api_instance.bulk_content_jobs_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_get: #{e}"
end
```

#### Using the bulk_content_jobs_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BulkContentJob>, Integer, Hash)> bulk_content_jobs_get_with_http_info(id, opts)

```ruby
begin
  # One content job with its progress and result.
  data, status_code, headers = api_instance.bulk_content_jobs_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BulkContentJob>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**BulkContentJob**](BulkContentJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## bulk_content_jobs_list

> <BulkContentJobPage> bulk_content_jobs_list(opts)

Content jobs, newest first: the requester's own, or everybody's with content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BulkApi.new
opts = {
  state: 'all', # String | 
  all: true, # Boolean | Everybody's jobs (content/jobs).
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Content jobs, newest first: the requester's own, or everybody's with content/jobs.
  result = api_instance.bulk_content_jobs_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_list: #{e}"
end
```

#### Using the bulk_content_jobs_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BulkContentJobPage>, Integer, Hash)> bulk_content_jobs_list_with_http_info(opts)

```ruby
begin
  # Content jobs, newest first: the requester's own, or everybody's with content/jobs.
  data, status_code, headers = api_instance.bulk_content_jobs_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BulkContentJobPage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** |  | [optional][default to &#39;all&#39;] |
| **all** | **Boolean** | Everybody&#39;s jobs (content/jobs). | [optional][default to false] |
| **limit** | **Integer** |  | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**BulkContentJobPage**](BulkContentJobPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## bulk_content_jobs_start

> <BulkContentJobStart> bulk_content_jobs_start(bulk_content_jobs_start_request)

Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::BulkApi.new
bulk_content_jobs_start_request = ExponentialCMS::BulkContentJobsStartRequest.new({type: 'type_example', params: 3.56}) # BulkContentJobsStartRequest | 

begin
  # Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.
  result = api_instance.bulk_content_jobs_start(bulk_content_jobs_start_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_start: #{e}"
end
```

#### Using the bulk_content_jobs_start_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BulkContentJobStart>, Integer, Hash)> bulk_content_jobs_start_with_http_info(bulk_content_jobs_start_request)

```ruby
begin
  # Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.
  data, status_code, headers = api_instance.bulk_content_jobs_start_with_http_info(bulk_content_jobs_start_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BulkContentJobStart>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling BulkApi->bulk_content_jobs_start_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bulk_content_jobs_start_request** | [**BulkContentJobsStartRequest**](BulkContentJobsStartRequest.md) |  |  |

### Return type

[**BulkContentJobStart**](BulkContentJobStart.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

