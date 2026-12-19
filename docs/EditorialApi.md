# ExponentialCMS::EditorialApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**editorial_approval_approve**](EditorialApi.md#editorial_approval_approve) | **POST** /editorial/approvals/{itemId}/approve | Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob). |
| [**editorial_approval_comment**](EditorialApi.md#editorial_approval_comment) | **POST** /editorial/approvals/{itemId}/comments | Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page). |
| [**editorial_approval_reject**](EditorialApi.md#editorial_approval_reject) | **POST** /editorial/approvals/{itemId}/reject | Rejects a waiting approval as one of its approvers. |
| [**editorial_capabilities**](EditorialApi.md#editorial_capabilities) | **GET** /editorial/capabilities | What a client needs to know before it edits: settings, upload limit, languages. |
| [**editorial_content_create**](EditorialApi.md#editorial_content_create) | **POST** /editorial/content | Creates content below a location (GraphQL createContent), a draft unless publish is true. |
| [**editorial_diff**](EditorialApi.md#editorial_diff) | **GET** /editorial/objects/{objectId}/diff | The field-wise difference of two versions of an object. |
| [**editorial_drafts_create**](EditorialApi.md#editorial_drafts_create) | **POST** /editorial/objects/{objectId}/drafts | Creates a draft of an object, from the current or a given version, in a language. |
| [**editorial_drafts_discard**](EditorialApi.md#editorial_drafts_discard) | **POST** /editorial/objects/{objectId}/versions/{version}/discard | Discards a draft the requester may remove. |
| [**editorial_drafts_form**](EditorialApi.md#editorial_drafts_form) | **GET** /editorial/objects/{objectId}/versions/{version}/form | What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session&#39;s form token. The form posts to content/edit. |
| [**editorial_drafts_publish**](EditorialApi.md#editorial_drafts_publish) | **POST** /editorial/objects/{objectId}/versions/{version}/publish | Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply). |
| [**editorial_drafts_update**](EditorialApi.md#editorial_drafts_update) | **PATCH** /editorial/objects/{objectId}/versions/{version} | Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft). |
| [**editorial_editing**](EditorialApi.md#editorial_editing) | **GET** /editorial/objects/{objectId}/editing | Who is editing an object: its drafts changed in the last hour, by version, language and author id. |
| [**editorial_inbox**](EditorialApi.md#editorial_inbox) | **GET** /editorial/inbox | The collaboration inbox of the requester: approvals and other items, newest first. |
| [**editorial_location_add**](EditorialApi.md#editorial_location_add) | **POST** /editorial/objects/{objectId}/locations | Places content at one more location (GraphQL addLocation). |
| [**editorial_location_hide**](EditorialApi.md#editorial_location_hide) | **POST** /editorial/locations/{nodeId}/hide | Hides a location and what is below it (GraphQL hideContent). |
| [**editorial_location_move**](EditorialApi.md#editorial_location_move) | **POST** /editorial/locations/{nodeId}/move | Moves a location below another (GraphQL moveContent). |
| [**editorial_location_remove**](EditorialApi.md#editorial_location_remove) | **DELETE** /editorial/locations/{nodeId} | Removes a location, to the trash by default (GraphQL deleteContent). |
| [**editorial_location_reveal**](EditorialApi.md#editorial_location_reveal) | **POST** /editorial/locations/{nodeId}/reveal | Reveals a hidden location (GraphQL revealContent). |
| [**editorial_lock_acquire**](EditorialApi.md#editorial_lock_acquire) | **POST** /editorial/objects/{objectId}/lock | Takes the edit lock of an object in a language, or extends one&#39;s own; 409 locked while another user holds it. |
| [**editorial_lock_force_release**](EditorialApi.md#editorial_lock_force_release) | **POST** /editorial/objects/{objectId}/lock/force-release | Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store. |
| [**editorial_lock_get**](EditorialApi.md#editorial_lock_get) | **GET** /editorial/objects/{objectId}/lock | Who holds an object in a language for editing, since when and until when. |
| [**editorial_lock_release**](EditorialApi.md#editorial_lock_release) | **POST** /editorial/objects/{objectId}/lock/release | Gives back one&#39;s own edit lock of an object in a language. |
| [**editorial_my_drafts**](EditorialApi.md#editorial_my_drafts) | **GET** /editorial/my-drafts | The drafts of the requester, newest first (content/draft). |
| [**editorial_preview_token**](EditorialApi.md#editorial_preview_token) | **POST** /editorial/objects/{objectId}/versions/{version}/preview-token | A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken). |
| [**editorial_schedule**](EditorialApi.md#editorial_schedule) | **GET** /editorial/objects/{objectId}/schedule | When an object is to be published and taken down, and whether its class can be scheduled. |
| [**editorial_schedule_set**](EditorialApi.md#editorial_schedule_set) | **POST** /editorial/objects/{objectId}/versions/{version}/schedule | Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked. |
| [**editorial_translation_add**](EditorialApi.md#editorial_translation_add) | **POST** /editorial/objects/{objectId}/translations/{language} | Adds a translation copied from the main language, with these fields (GraphQL translateContent). |
| [**editorial_translation_remove**](EditorialApi.md#editorial_translation_remove) | **DELETE** /editorial/objects/{objectId}/translations/{language} | Removes a translation (content/removetranslation); never the main or the last language. |
| [**editorial_version**](EditorialApi.md#editorial_version) | **GET** /editorial/objects/{objectId}/versions/{version} | One version of an object. |
| [**editorial_versions**](EditorialApi.md#editorial_versions) | **GET** /editorial/objects/{objectId}/versions | The versions of an object the requester may read, newest first. |


## editorial_approval_approve

> <EditorialInboxItem> editorial_approval_approve(item_id, opts)

Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
item_id = 56 # Integer | 
opts = {
  editorial_approval_approve_request: ExponentialCMS::EditorialApprovalApproveRequest.new # EditorialApprovalApproveRequest | 
}

begin
  # Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
  result = api_instance.editorial_approval_approve(item_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_approval_approve: #{e}"
end
```

#### Using the editorial_approval_approve_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialInboxItem>, Integer, Hash)> editorial_approval_approve_with_http_info(item_id, opts)

```ruby
begin
  # Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
  data, status_code, headers = api_instance.editorial_approval_approve_with_http_info(item_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialInboxItem>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_approval_approve_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **item_id** | **Integer** |  |  |
| **editorial_approval_approve_request** | [**EditorialApprovalApproveRequest**](EditorialApprovalApproveRequest.md) |  | [optional] |

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_approval_comment

> <EditorialInboxItem> editorial_approval_comment(item_id, editorial_approval_comment_request)

Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
item_id = 56 # Integer | 
editorial_approval_comment_request = ExponentialCMS::EditorialApprovalCommentRequest.new({text: 'text_example'}) # EditorialApprovalCommentRequest | 

begin
  # Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
  result = api_instance.editorial_approval_comment(item_id, editorial_approval_comment_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_approval_comment: #{e}"
end
```

#### Using the editorial_approval_comment_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialInboxItem>, Integer, Hash)> editorial_approval_comment_with_http_info(item_id, editorial_approval_comment_request)

```ruby
begin
  # Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
  data, status_code, headers = api_instance.editorial_approval_comment_with_http_info(item_id, editorial_approval_comment_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialInboxItem>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_approval_comment_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **item_id** | **Integer** |  |  |
| **editorial_approval_comment_request** | [**EditorialApprovalCommentRequest**](EditorialApprovalCommentRequest.md) |  |  |

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_approval_reject

> <EditorialInboxItem> editorial_approval_reject(item_id, opts)

Rejects a waiting approval as one of its approvers.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
item_id = 56 # Integer | 
opts = {
  editorial_approval_reject_request: ExponentialCMS::EditorialApprovalRejectRequest.new # EditorialApprovalRejectRequest | 
}

begin
  # Rejects a waiting approval as one of its approvers.
  result = api_instance.editorial_approval_reject(item_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_approval_reject: #{e}"
end
```

#### Using the editorial_approval_reject_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialInboxItem>, Integer, Hash)> editorial_approval_reject_with_http_info(item_id, opts)

```ruby
begin
  # Rejects a waiting approval as one of its approvers.
  data, status_code, headers = api_instance.editorial_approval_reject_with_http_info(item_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialInboxItem>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_approval_reject_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **item_id** | **Integer** |  |  |
| **editorial_approval_reject_request** | [**EditorialApprovalRejectRequest**](EditorialApprovalRejectRequest.md) |  | [optional] |

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_capabilities

> <EditorialCapabilities> editorial_capabilities(opts)

What a client needs to know before it edits: settings, upload limit, languages.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # What a client needs to know before it edits: settings, upload limit, languages.
  result = api_instance.editorial_capabilities(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_capabilities: #{e}"
end
```

#### Using the editorial_capabilities_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialCapabilities>, Integer, Hash)> editorial_capabilities_with_http_info(opts)

```ruby
begin
  # What a client needs to know before it edits: settings, upload limit, languages.
  data, status_code, headers = api_instance.editorial_capabilities_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialCapabilities>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_capabilities_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialCapabilities**](EditorialCapabilities.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_content_create

> <EditorialContentResult> editorial_content_create(editorial_content_create_request)

Creates content below a location (GraphQL createContent), a draft unless publish is true.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
editorial_content_create_request = ExponentialCMS::EditorialContentCreateRequest.new({parent_node_id: 37, class_identifier: 'class_identifier_example', fields: [ExponentialCMS::EditorialField.new({identifier: 'identifier_example'})]}) # EditorialContentCreateRequest | 

begin
  # Creates content below a location (GraphQL createContent), a draft unless publish is true.
  result = api_instance.editorial_content_create(editorial_content_create_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_content_create: #{e}"
end
```

#### Using the editorial_content_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_content_create_with_http_info(editorial_content_create_request)

```ruby
begin
  # Creates content below a location (GraphQL createContent), a draft unless publish is true.
  data, status_code, headers = api_instance.editorial_content_create_with_http_info(editorial_content_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_content_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **editorial_content_create_request** | [**EditorialContentCreateRequest**](EditorialContentCreateRequest.md) |  |  |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_diff

> <EditorialDiff> editorial_diff(content_object_id, from, opts)

The field-wise difference of two versions of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
from = 56 # Integer | 
opts = {
  to: 56, # Integer | Default: the current version.
  language: 'language_example', # String | Default: the object's main language.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The field-wise difference of two versions of an object.
  result = api_instance.editorial_diff(content_object_id, from, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_diff: #{e}"
end
```

#### Using the editorial_diff_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialDiff>, Integer, Hash)> editorial_diff_with_http_info(content_object_id, from, opts)

```ruby
begin
  # The field-wise difference of two versions of an object.
  data, status_code, headers = api_instance.editorial_diff_with_http_info(content_object_id, from, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialDiff>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_diff_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **from** | **Integer** |  |  |
| **to** | **Integer** | Default: the current version. | [optional] |
| **language** | **String** | Default: the object&#39;s main language. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialDiff**](EditorialDiff.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_drafts_create

> <EditorialVersion> editorial_drafts_create(content_object_id, opts)

Creates a draft of an object, from the current or a given version, in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  if_match: 'if_match_example', # String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  editorial_drafts_create_request: ExponentialCMS::EditorialDraftsCreateRequest.new # EditorialDraftsCreateRequest | 
}

begin
  # Creates a draft of an object, from the current or a given version, in a language.
  result = api_instance.editorial_drafts_create(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_create: #{e}"
end
```

#### Using the editorial_drafts_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialVersion>, Integer, Hash)> editorial_drafts_create_with_http_info(content_object_id, opts)

```ruby
begin
  # Creates a draft of an object, from the current or a given version, in a language.
  data, status_code, headers = api_instance.editorial_drafts_create_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialVersion>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **if_match** | **String** | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] |
| **editorial_drafts_create_request** | [**EditorialDraftsCreateRequest**](EditorialDraftsCreateRequest.md) |  | [optional] |

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_drafts_discard

> <EditorialVersion> editorial_drafts_discard(content_object_id, version)

Discards a draft the requester may remove.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 

begin
  # Discards a draft the requester may remove.
  result = api_instance.editorial_drafts_discard(content_object_id, version)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_discard: #{e}"
end
```

#### Using the editorial_drafts_discard_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialVersion>, Integer, Hash)> editorial_drafts_discard_with_http_info(content_object_id, version)

```ruby
begin
  # Discards a draft the requester may remove.
  data, status_code, headers = api_instance.editorial_drafts_discard_with_http_info(content_object_id, version)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialVersion>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_discard_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_drafts_form

> <EditorialForm> editorial_drafts_form(content_object_id, version, opts)

What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
opts = {
  language: 'language_example', # String | Default: the draft's initial language.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.
  result = api_instance.editorial_drafts_form(content_object_id, version, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_form: #{e}"
end
```

#### Using the editorial_drafts_form_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialForm>, Integer, Hash)> editorial_drafts_form_with_http_info(content_object_id, version, opts)

```ruby
begin
  # What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.
  data, status_code, headers = api_instance.editorial_drafts_form_with_http_info(content_object_id, version, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialForm>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_form_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **language** | **String** | Default: the draft&#39;s initial language. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialForm**](EditorialForm.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_drafts_publish

> <EditorialScheduleResult> editorial_drafts_publish(content_object_id, version, opts)

Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).

Optimistic concurrency: with expectedVersion, 409 conflict when another version than that one is published now; with If-Match (the ETag of the draft), 412 conflict when the draft changed since it was read. Nothing is published then. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
opts = {
  if_match: 'if_match_example', # String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  editorial_drafts_publish_request: ExponentialCMS::EditorialDraftsPublishRequest.new # EditorialDraftsPublishRequest | 
}

begin
  # Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
  result = api_instance.editorial_drafts_publish(content_object_id, version, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_publish: #{e}"
end
```

#### Using the editorial_drafts_publish_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialScheduleResult>, Integer, Hash)> editorial_drafts_publish_with_http_info(content_object_id, version, opts)

```ruby
begin
  # Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
  data, status_code, headers = api_instance.editorial_drafts_publish_with_http_info(content_object_id, version, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialScheduleResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_publish_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **if_match** | **String** | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] |
| **editorial_drafts_publish_request** | [**EditorialDraftsPublishRequest**](EditorialDraftsPublishRequest.md) |  | [optional] |

### Return type

[**EditorialScheduleResult**](EditorialScheduleResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_drafts_update

> <EditorialVersion> editorial_drafts_update(content_object_id, version, editorial_drafts_update_request, opts)

Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).

The fields take the encoding of editorial.content.create (EditorialField). The rules are content/edit: the author of the draft who may edit the object in the language. With If-Match (the ETag of editorial.version, editorial.drafts.create or an earlier update): 412 conflict when the draft changed since; nothing is written. The answer carries the new ETag. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
editorial_drafts_update_request = ExponentialCMS::EditorialDraftsUpdateRequest.new({fields: [ExponentialCMS::EditorialField.new({identifier: 'identifier_example'})]}) # EditorialDraftsUpdateRequest | 
opts = {
  if_match: 'if_match_example' # String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
}

begin
  # Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).
  result = api_instance.editorial_drafts_update(content_object_id, version, editorial_drafts_update_request, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_update: #{e}"
end
```

#### Using the editorial_drafts_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialVersion>, Integer, Hash)> editorial_drafts_update_with_http_info(content_object_id, version, editorial_drafts_update_request, opts)

```ruby
begin
  # Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).
  data, status_code, headers = api_instance.editorial_drafts_update_with_http_info(content_object_id, version, editorial_drafts_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialVersion>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_drafts_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **editorial_drafts_update_request** | [**EditorialDraftsUpdateRequest**](EditorialDraftsUpdateRequest.md) |  |  |
| **if_match** | **String** | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] |

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_editing

> <EditorialEditing> editorial_editing(content_object_id, opts)

Who is editing an object: its drafts changed in the last hour, by version, language and author id.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Who is editing an object: its drafts changed in the last hour, by version, language and author id.
  result = api_instance.editorial_editing(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_editing: #{e}"
end
```

#### Using the editorial_editing_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialEditing>, Integer, Hash)> editorial_editing_with_http_info(content_object_id, opts)

```ruby
begin
  # Who is editing an object: its drafts changed in the last hour, by version, language and author id.
  data, status_code, headers = api_instance.editorial_editing_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialEditing>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_editing_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialEditing**](EditorialEditing.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_inbox

> <EditorialInbox> editorial_inbox(opts)

The collaboration inbox of the requester: approvals and other items, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
opts = {
  status: 'all', # String | 
  role: 'all', # String | 
  type: 'type_example', # String | A collaboration type (ezapprove ...).
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The collaboration inbox of the requester: approvals and other items, newest first.
  result = api_instance.editorial_inbox(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_inbox: #{e}"
end
```

#### Using the editorial_inbox_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialInbox>, Integer, Hash)> editorial_inbox_with_http_info(opts)

```ruby
begin
  # The collaboration inbox of the requester: approvals and other items, newest first.
  data, status_code, headers = api_instance.editorial_inbox_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialInbox>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_inbox_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional][default to &#39;all&#39;] |
| **role** | **String** |  | [optional][default to &#39;all&#39;] |
| **type** | **String** | A collaboration type (ezapprove ...). | [optional] |
| **limit** | **Integer** |  | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialInbox**](EditorialInbox.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_location_add

> <EditorialContentResult> editorial_location_add(content_object_id, editorial_location_add_request)

Places content at one more location (GraphQL addLocation).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
editorial_location_add_request = ExponentialCMS::EditorialLocationAddRequest.new({parent_node_id: 37}) # EditorialLocationAddRequest | 

begin
  # Places content at one more location (GraphQL addLocation).
  result = api_instance.editorial_location_add(content_object_id, editorial_location_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_add: #{e}"
end
```

#### Using the editorial_location_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_location_add_with_http_info(content_object_id, editorial_location_add_request)

```ruby
begin
  # Places content at one more location (GraphQL addLocation).
  data, status_code, headers = api_instance.editorial_location_add_with_http_info(content_object_id, editorial_location_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **editorial_location_add_request** | [**EditorialLocationAddRequest**](EditorialLocationAddRequest.md) |  |  |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_location_hide

> <EditorialContentResult> editorial_location_hide(node_id)

Hides a location and what is below it (GraphQL hideContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
node_id = 56 # Integer | 

begin
  # Hides a location and what is below it (GraphQL hideContent).
  result = api_instance.editorial_location_hide(node_id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_hide: #{e}"
end
```

#### Using the editorial_location_hide_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_location_hide_with_http_info(node_id)

```ruby
begin
  # Hides a location and what is below it (GraphQL hideContent).
  data, status_code, headers = api_instance.editorial_location_hide_with_http_info(node_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_hide_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_location_move

> <EditorialContentResult> editorial_location_move(node_id, editorial_location_move_request)

Moves a location below another (GraphQL moveContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
node_id = 56 # Integer | 
editorial_location_move_request = ExponentialCMS::EditorialLocationMoveRequest.new({new_parent_node_id: 37}) # EditorialLocationMoveRequest | 

begin
  # Moves a location below another (GraphQL moveContent).
  result = api_instance.editorial_location_move(node_id, editorial_location_move_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_move: #{e}"
end
```

#### Using the editorial_location_move_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_location_move_with_http_info(node_id, editorial_location_move_request)

```ruby
begin
  # Moves a location below another (GraphQL moveContent).
  data, status_code, headers = api_instance.editorial_location_move_with_http_info(node_id, editorial_location_move_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_move_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **editorial_location_move_request** | [**EditorialLocationMoveRequest**](EditorialLocationMoveRequest.md) |  |  |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_location_remove

> <EditorialContentResult> editorial_location_remove(node_id, opts)

Removes a location, to the trash by default (GraphQL deleteContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
node_id = 56 # Integer | 
opts = {
  editorial_location_remove_request: ExponentialCMS::EditorialLocationRemoveRequest.new # EditorialLocationRemoveRequest | 
}

begin
  # Removes a location, to the trash by default (GraphQL deleteContent).
  result = api_instance.editorial_location_remove(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_remove: #{e}"
end
```

#### Using the editorial_location_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_location_remove_with_http_info(node_id, opts)

```ruby
begin
  # Removes a location, to the trash by default (GraphQL deleteContent).
  data, status_code, headers = api_instance.editorial_location_remove_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **editorial_location_remove_request** | [**EditorialLocationRemoveRequest**](EditorialLocationRemoveRequest.md) |  | [optional] |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_location_reveal

> <EditorialContentResult> editorial_location_reveal(node_id)

Reveals a hidden location (GraphQL revealContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
node_id = 56 # Integer | 

begin
  # Reveals a hidden location (GraphQL revealContent).
  result = api_instance.editorial_location_reveal(node_id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_reveal: #{e}"
end
```

#### Using the editorial_location_reveal_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_location_reveal_with_http_info(node_id)

```ruby
begin
  # Reveals a hidden location (GraphQL revealContent).
  data, status_code, headers = api_instance.editorial_location_reveal_with_http_info(node_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_location_reveal_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_lock_acquire

> <EditorialLock> editorial_lock_acquire(content_object_id, opts)

Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  editorial_lock_acquire_request: ExponentialCMS::EditorialLockAcquireRequest.new # EditorialLockAcquireRequest | 
}

begin
  # Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.
  result = api_instance.editorial_lock_acquire(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_acquire: #{e}"
end
```

#### Using the editorial_lock_acquire_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialLock>, Integer, Hash)> editorial_lock_acquire_with_http_info(content_object_id, opts)

```ruby
begin
  # Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.
  data, status_code, headers = api_instance.editorial_lock_acquire_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialLock>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_acquire_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **editorial_lock_acquire_request** | [**EditorialLockAcquireRequest**](EditorialLockAcquireRequest.md) |  | [optional] |

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_lock_force_release

> <EditorialLock> editorial_lock_force_release(content_object_id, opts)

Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  editorial_lock_force_release_request: ExponentialCMS::EditorialLockForceReleaseRequest.new # EditorialLockForceReleaseRequest | 
}

begin
  # Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
  result = api_instance.editorial_lock_force_release(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_force_release: #{e}"
end
```

#### Using the editorial_lock_force_release_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialLock>, Integer, Hash)> editorial_lock_force_release_with_http_info(content_object_id, opts)

```ruby
begin
  # Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
  data, status_code, headers = api_instance.editorial_lock_force_release_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialLock>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_force_release_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **editorial_lock_force_release_request** | [**EditorialLockForceReleaseRequest**](EditorialLockForceReleaseRequest.md) |  | [optional] |

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_lock_get

> <EditorialLock> editorial_lock_get(content_object_id, opts)

Who holds an object in a language for editing, since when and until when.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  language: 'language_example', # String | Default: the object's main language.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Who holds an object in a language for editing, since when and until when.
  result = api_instance.editorial_lock_get(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_get: #{e}"
end
```

#### Using the editorial_lock_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialLock>, Integer, Hash)> editorial_lock_get_with_http_info(content_object_id, opts)

```ruby
begin
  # Who holds an object in a language for editing, since when and until when.
  data, status_code, headers = api_instance.editorial_lock_get_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialLock>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **language** | **String** | Default: the object&#39;s main language. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_lock_release

> <EditorialLock> editorial_lock_release(content_object_id, opts)

Gives back one's own edit lock of an object in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  editorial_lock_force_release_request: ExponentialCMS::EditorialLockForceReleaseRequest.new # EditorialLockForceReleaseRequest | 
}

begin
  # Gives back one's own edit lock of an object in a language.
  result = api_instance.editorial_lock_release(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_release: #{e}"
end
```

#### Using the editorial_lock_release_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialLock>, Integer, Hash)> editorial_lock_release_with_http_info(content_object_id, opts)

```ruby
begin
  # Gives back one's own edit lock of an object in a language.
  data, status_code, headers = api_instance.editorial_lock_release_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialLock>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_lock_release_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **editorial_lock_force_release_request** | [**EditorialLockForceReleaseRequest**](EditorialLockForceReleaseRequest.md) |  | [optional] |

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_my_drafts

> <EditorialMyDraftPage> editorial_my_drafts(opts)

The drafts of the requester, newest first (content/draft).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The drafts of the requester, newest first (content/draft).
  result = api_instance.editorial_my_drafts(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_my_drafts: #{e}"
end
```

#### Using the editorial_my_drafts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialMyDraftPage>, Integer, Hash)> editorial_my_drafts_with_http_info(opts)

```ruby
begin
  # The drafts of the requester, newest first (content/draft).
  data, status_code, headers = api_instance.editorial_my_drafts_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialMyDraftPage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_my_drafts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialMyDraftPage**](EditorialMyDraftPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_preview_token

> <EditorialPreviewToken> editorial_preview_token(content_object_id, version, opts)

A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
opts = {
  editorial_preview_token_request: ExponentialCMS::EditorialPreviewTokenRequest.new # EditorialPreviewTokenRequest | 
}

begin
  # A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
  result = api_instance.editorial_preview_token(content_object_id, version, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_preview_token: #{e}"
end
```

#### Using the editorial_preview_token_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialPreviewToken>, Integer, Hash)> editorial_preview_token_with_http_info(content_object_id, version, opts)

```ruby
begin
  # A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
  data, status_code, headers = api_instance.editorial_preview_token_with_http_info(content_object_id, version, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialPreviewToken>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_preview_token_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **editorial_preview_token_request** | [**EditorialPreviewTokenRequest**](EditorialPreviewTokenRequest.md) |  | [optional] |

### Return type

[**EditorialPreviewToken**](EditorialPreviewToken.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_schedule

> <EditorialSchedule> editorial_schedule(content_object_id, opts)

When an object is to be published and taken down, and whether its class can be scheduled.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # When an object is to be published and taken down, and whether its class can be scheduled.
  result = api_instance.editorial_schedule(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_schedule: #{e}"
end
```

#### Using the editorial_schedule_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialSchedule>, Integer, Hash)> editorial_schedule_with_http_info(content_object_id, opts)

```ruby
begin
  # When an object is to be published and taken down, and whether its class can be scheduled.
  data, status_code, headers = api_instance.editorial_schedule_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialSchedule>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_schedule_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialSchedule**](EditorialSchedule.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_schedule_set

> <EditorialScheduleResult> editorial_schedule_set(content_object_id, version, opts)

Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
opts = {
  editorial_schedule_set_request: ExponentialCMS::EditorialScheduleSetRequest.new # EditorialScheduleSetRequest | 
}

begin
  # Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
  result = api_instance.editorial_schedule_set(content_object_id, version, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_schedule_set: #{e}"
end
```

#### Using the editorial_schedule_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialScheduleResult>, Integer, Hash)> editorial_schedule_set_with_http_info(content_object_id, version, opts)

```ruby
begin
  # Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
  data, status_code, headers = api_instance.editorial_schedule_set_with_http_info(content_object_id, version, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialScheduleResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_schedule_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **editorial_schedule_set_request** | [**EditorialScheduleSetRequest**](EditorialScheduleSetRequest.md) |  | [optional] |

### Return type

[**EditorialScheduleResult**](EditorialScheduleResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_translation_add

> <EditorialContentResult> editorial_translation_add(content_object_id, language, opts)

Adds a translation copied from the main language, with these fields (GraphQL translateContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
language = 'language_example' # String | 
opts = {
  editorial_translation_add_request: ExponentialCMS::EditorialTranslationAddRequest.new # EditorialTranslationAddRequest | 
}

begin
  # Adds a translation copied from the main language, with these fields (GraphQL translateContent).
  result = api_instance.editorial_translation_add(content_object_id, language, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_translation_add: #{e}"
end
```

#### Using the editorial_translation_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_translation_add_with_http_info(content_object_id, language, opts)

```ruby
begin
  # Adds a translation copied from the main language, with these fields (GraphQL translateContent).
  data, status_code, headers = api_instance.editorial_translation_add_with_http_info(content_object_id, language, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_translation_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **language** | **String** |  |  |
| **editorial_translation_add_request** | [**EditorialTranslationAddRequest**](EditorialTranslationAddRequest.md) |  | [optional] |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## editorial_translation_remove

> <EditorialContentResult> editorial_translation_remove(content_object_id, language)

Removes a translation (content/removetranslation); never the main or the last language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
language = 'language_example' # String | 

begin
  # Removes a translation (content/removetranslation); never the main or the last language.
  result = api_instance.editorial_translation_remove(content_object_id, language)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_translation_remove: #{e}"
end
```

#### Using the editorial_translation_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialContentResult>, Integer, Hash)> editorial_translation_remove_with_http_info(content_object_id, language)

```ruby
begin
  # Removes a translation (content/removetranslation); never the main or the last language.
  data, status_code, headers = api_instance.editorial_translation_remove_with_http_info(content_object_id, language)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialContentResult>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_translation_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **language** | **String** |  |  |

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_version

> <EditorialVersion> editorial_version(content_object_id, version, opts)

One version of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One version of an object.
  result = api_instance.editorial_version(content_object_id, version, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_version: #{e}"
end
```

#### Using the editorial_version_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialVersion>, Integer, Hash)> editorial_version_with_http_info(content_object_id, version, opts)

```ruby
begin
  # One version of an object.
  data, status_code, headers = api_instance.editorial_version_with_http_info(content_object_id, version, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialVersion>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_version_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## editorial_versions

> <EditorialVersionPage> editorial_versions(content_object_id, opts)

The versions of an object the requester may read, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::EditorialApi.new
content_object_id = 56 # Integer | 
opts = {
  status: 'all', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The versions of an object the requester may read, newest first.
  result = api_instance.editorial_versions(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_versions: #{e}"
end
```

#### Using the editorial_versions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EditorialVersionPage>, Integer, Hash)> editorial_versions_with_http_info(content_object_id, opts)

```ruby
begin
  # The versions of an object the requester may read, newest first.
  data, status_code, headers = api_instance.editorial_versions_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EditorialVersionPage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling EditorialApi->editorial_versions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **status** | **String** |  | [optional][default to &#39;all&#39;] |
| **limit** | **Integer** |  | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**EditorialVersionPage**](EditorialVersionPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

