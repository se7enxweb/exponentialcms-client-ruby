# ExponentialCMS::MediaApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**media_aliases**](MediaApi.md#media_aliases) | **GET** /media/aliases | The image aliases of the site: sizes, filters and the formats it negotiates. |
| [**media_focal_point_set**](MediaApi.md#media_focal_point_set) | **POST** /media/images/{contentId}/{attribute}/focal-point | Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester. |
| [**media_image**](MediaApi.md#media_image) | **GET** /media/images/{contentId}/{attribute} | An image field: its variations, a srcset, the focal point and crop, the alternative text. |
| [**media_metadata**](MediaApi.md#media_metadata) | **GET** /media/files/{contentId}/{attribute} | An image or file field: name, type, size, dimensions, PDF pages and EXIF without position. |
| [**media_upload_commit**](MediaApi.md#media_upload_commit) | **POST** /media/uploads/{uploadId}/commit | Writes a received and checked upload into its field of the draft (the draft is not published). |
| [**media_upload_sign**](MediaApi.md#media_upload_sign) | **POST** /media/uploads | A short-lived signed address to send one file to, for a file field of a draft of the requester. |
| [**media_upload_status**](MediaApi.md#media_upload_status) | **GET** /media/uploads/{uploadId} | An upload of the requester: received, refused with the reason, committed. |


## media_aliases

> <MediaAliases> media_aliases(opts)

The image aliases of the site: sizes, filters and the formats it negotiates.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MediaApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The image aliases of the site: sizes, filters and the formats it negotiates.
  result = api_instance.media_aliases(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_aliases: #{e}"
end
```

#### Using the media_aliases_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MediaAliases>, Integer, Hash)> media_aliases_with_http_info(opts)

```ruby
begin
  # The image aliases of the site: sizes, filters and the formats it negotiates.
  data, status_code, headers = api_instance.media_aliases_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MediaAliases>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_aliases_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**MediaAliases**](MediaAliases.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## media_focal_point_set

> <MediaFocalPointResult> media_focal_point_set(content_id, attribute, media_focal_point_set_request)

Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MediaApi.new
content_id = 56 # Integer | 
attribute = 'attribute_example' # String | 
media_focal_point_set_request = ExponentialCMS::MediaFocalPointSetRequest.new({version: 37, focal_point: ExponentialCMS::MediaFocalPoint.new({x: 3.56, y: 3.56})}) # MediaFocalPointSetRequest | 

begin
  # Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
  result = api_instance.media_focal_point_set(content_id, attribute, media_focal_point_set_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_focal_point_set: #{e}"
end
```

#### Using the media_focal_point_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MediaFocalPointResult>, Integer, Hash)> media_focal_point_set_with_http_info(content_id, attribute, media_focal_point_set_request)

```ruby
begin
  # Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
  data, status_code, headers = api_instance.media_focal_point_set_with_http_info(content_id, attribute, media_focal_point_set_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MediaFocalPointResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_focal_point_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **attribute** | **String** |  |  |
| **media_focal_point_set_request** | [**MediaFocalPointSetRequest**](MediaFocalPointSetRequest.md) |  |  |

### Return type

[**MediaFocalPointResult**](MediaFocalPointResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## media_image

> <MediaImage> media_image(content_id, attribute, opts)

An image field: its variations, a srcset, the focal point and crop, the alternative text.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MediaApi.new
content_id = 56 # Integer | 
attribute = 'attribute_example' # String | 
opts = {
  language: 'language_example', # String | 
  aliases: ['inner_example'], # Array<String> | The aliases to answer (default: every alias of AliasList[]).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # An image field: its variations, a srcset, the focal point and crop, the alternative text.
  result = api_instance.media_image(content_id, attribute, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_image: #{e}"
end
```

#### Using the media_image_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MediaImage>, Integer, Hash)> media_image_with_http_info(content_id, attribute, opts)

```ruby
begin
  # An image field: its variations, a srcset, the focal point and crop, the alternative text.
  data, status_code, headers = api_instance.media_image_with_http_info(content_id, attribute, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MediaImage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_image_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **attribute** | **String** |  |  |
| **language** | **String** |  | [optional] |
| **aliases** | [**Array&lt;String&gt;**](String.md) | The aliases to answer (default: every alias of AliasList[]). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**MediaImage**](MediaImage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## media_metadata

> <MediaMetadata> media_metadata(content_id, attribute, opts)

An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MediaApi.new
content_id = 56 # Integer | 
attribute = 'attribute_example' # String | 
opts = {
  language: 'language_example', # String | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
  result = api_instance.media_metadata(content_id, attribute, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_metadata: #{e}"
end
```

#### Using the media_metadata_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MediaMetadata>, Integer, Hash)> media_metadata_with_http_info(content_id, attribute, opts)

```ruby
begin
  # An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
  data, status_code, headers = api_instance.media_metadata_with_http_info(content_id, attribute, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MediaMetadata>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_metadata_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_id** | **Integer** |  |  |
| **attribute** | **String** |  |  |
| **language** | **String** |  | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**MediaMetadata**](MediaMetadata.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## media_upload_commit

> <MediaUpload> media_upload_commit(upload_id, opts)

Writes a received and checked upload into its field of the draft (the draft is not published).

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MediaApi.new
upload_id = 'upload_id_example' # String | 
opts = {
  media_upload_commit_request: ExponentialCMS::MediaUploadCommitRequest.new # MediaUploadCommitRequest | 
}

begin
  # Writes a received and checked upload into its field of the draft (the draft is not published).
  result = api_instance.media_upload_commit(upload_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_upload_commit: #{e}"
end
```

#### Using the media_upload_commit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MediaUpload>, Integer, Hash)> media_upload_commit_with_http_info(upload_id, opts)

```ruby
begin
  # Writes a received and checked upload into its field of the draft (the draft is not published).
  data, status_code, headers = api_instance.media_upload_commit_with_http_info(upload_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MediaUpload>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_upload_commit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **upload_id** | **String** |  |  |
| **media_upload_commit_request** | [**MediaUploadCommitRequest**](MediaUploadCommitRequest.md) |  | [optional] |

### Return type

[**MediaUpload**](MediaUpload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## media_upload_sign

> <MediaUploadSigned> media_upload_sign(media_upload_sign_request)

A short-lived signed address to send one file to, for a file field of a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MediaApi.new
media_upload_sign_request = ExponentialCMS::MediaUploadSignRequest.new({content_id: 37, version: 37, attribute: 'attribute_example', name: 'name_example', size: 37}) # MediaUploadSignRequest | 

begin
  # A short-lived signed address to send one file to, for a file field of a draft of the requester.
  result = api_instance.media_upload_sign(media_upload_sign_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_upload_sign: #{e}"
end
```

#### Using the media_upload_sign_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MediaUploadSigned>, Integer, Hash)> media_upload_sign_with_http_info(media_upload_sign_request)

```ruby
begin
  # A short-lived signed address to send one file to, for a file field of a draft of the requester.
  data, status_code, headers = api_instance.media_upload_sign_with_http_info(media_upload_sign_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MediaUploadSigned>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_upload_sign_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **media_upload_sign_request** | [**MediaUploadSignRequest**](MediaUploadSignRequest.md) |  |  |

### Return type

[**MediaUploadSigned**](MediaUploadSigned.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## media_upload_status

> <MediaUpload> media_upload_status(upload_id, opts)

An upload of the requester: received, refused with the reason, committed.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::MediaApi.new
upload_id = 'upload_id_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # An upload of the requester: received, refused with the reason, committed.
  result = api_instance.media_upload_status(upload_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_upload_status: #{e}"
end
```

#### Using the media_upload_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<MediaUpload>, Integer, Hash)> media_upload_status_with_http_info(upload_id, opts)

```ruby
begin
  # An upload of the requester: received, refused with the reason, committed.
  data, status_code, headers = api_instance.media_upload_status_with_http_info(upload_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <MediaUpload>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling MediaApi->media_upload_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **upload_id** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**MediaUpload**](MediaUpload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

