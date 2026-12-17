# ExponentialCMS::ExportApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**export_pdf**](ExportApi.md#export_pdf) | **POST** /export/pdf | Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it. |
| [**export_pdf_download**](ExportApi.md#export_pdf_download) | **GET** /export/pdf/{id}/download | A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs. |
| [**export_pdf_job**](ExportApi.md#export_pdf_job) | **GET** /export/pdf/{id} | A PDF job: its state and progress. |


## export_pdf

> <ExportPdfStart> export_pdf(export_pdf_request)

Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ExportApi.new
export_pdf_request = ExponentialCMS::ExportPdfRequest.new({node_id: 37}) # ExportPdfRequest | 

begin
  # Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.
  result = api_instance.export_pdf(export_pdf_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ExportApi->export_pdf: #{e}"
end
```

#### Using the export_pdf_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExportPdfStart>, Integer, Hash)> export_pdf_with_http_info(export_pdf_request)

```ruby
begin
  # Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.
  data, status_code, headers = api_instance.export_pdf_with_http_info(export_pdf_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExportPdfStart>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ExportApi->export_pdf_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **export_pdf_request** | [**ExportPdfRequest**](ExportPdfRequest.md) |  |  |

### Return type

[**ExportPdfStart**](ExportPdfStart.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## export_pdf_download

> <ExportPdfDownload> export_pdf_download(id, opts)

A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ExportApi.new
id = 'id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.
  result = api_instance.export_pdf_download(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ExportApi->export_pdf_download: #{e}"
end
```

#### Using the export_pdf_download_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExportPdfDownload>, Integer, Hash)> export_pdf_download_with_http_info(id, opts)

```ruby
begin
  # A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.
  data, status_code, headers = api_instance.export_pdf_download_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExportPdfDownload>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ExportApi->export_pdf_download_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ExportPdfDownload**](ExportPdfDownload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## export_pdf_job

> <ExportPdfJob> export_pdf_job(id, opts)

A PDF job: its state and progress.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ExportApi.new
id = 'id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # A PDF job: its state and progress.
  result = api_instance.export_pdf_job(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ExportApi->export_pdf_job: #{e}"
end
```

#### Using the export_pdf_job_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExportPdfJob>, Integer, Hash)> export_pdf_job_with_http_info(id, opts)

```ruby
begin
  # A PDF job: its state and progress.
  data, status_code, headers = api_instance.export_pdf_job_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExportPdfJob>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ExportApi->export_pdf_job_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ExportPdfJob**](ExportPdfJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

