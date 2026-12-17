# ExponentialCMS::AccountApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**account_api_keys_create**](AccountApi.md#account_api_keys_create) | **POST** /account/api-keys | Make an API key for the user; its token is answered once. Not with an API key. |
| [**account_api_keys_list**](AccountApi.md#account_api_keys_list) | **GET** /account/api-keys | The user&#39;s own API keys, what a new one may have. |
| [**account_api_keys_revoke**](AccountApi.md#account_api_keys_revoke) | **DELETE** /account/api-keys/{id} | Revoke one of the user&#39;s own API keys (also the one this request uses). |
| [**account_avatar_delete**](AccountApi.md#account_avatar_delete) | **DELETE** /account/avatar | Remove the picture; published as a new version. |
| [**account_avatar_set**](AccountApi.md#account_avatar_set) | **PUT** /account/avatar | A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version. |
| [**account_email_change**](AccountApi.md#account_email_change) | **POST** /account/email | A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts. |
| [**account_gdpr_deletion_cancel**](AccountApi.md#account_gdpr_deletion_cancel) | **DELETE** /account/gdpr/deletion | Cancel the deletion request before it is due. |
| [**account_gdpr_deletion_request**](AccountApi.md#account_gdpr_deletion_request) | **POST** /account/gdpr/deletion | Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts. |
| [**account_gdpr_deletion_status**](AccountApi.md#account_gdpr_deletion_status) | **GET** /account/gdpr/deletion | Whether the user asked to delete the account, and when it is due. |
| [**account_gdpr_export**](AccountApi.md#account_gdpr_export) | **GET** /account/gdpr/export | The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password). |
| [**account_me**](AccountApi.md#account_me) | **GET** /account/me | The user the request acts as: login, e-mail, name, groups, how it signed in. |
| [**account_password_change**](AccountApi.md#account_password_change) | **POST** /account/password | Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key. |
| [**account_preferences_get**](AccountApi.md#account_preferences_get) | **GET** /account/preferences | The preferences of the user that the site opens to the API. |
| [**account_preferences_set**](AccountApi.md#account_preferences_set) | **PATCH** /account/preferences | Set one preference the site opens to the API. |
| [**account_profile_get**](AccountApi.md#account_profile_get) | **GET** /account/profile | The fields of the user&#39;s own object that the API may answer, which of them may be changed, the picture. |
| [**account_profile_update**](AccountApi.md#account_profile_update) | **PATCH** /account/profile | Change fields of the user&#39;s own object that the site opens (ProfileFieldList[]); published as a new version. |
| [**account_sessions_list**](AccountApi.md#account_sessions_list) | **GET** /account/sessions | The user&#39;s signed-in sessions now, the current one first. |
| [**account_sessions_revoke**](AccountApi.md#account_sessions_revoke) | **DELETE** /account/sessions/{id} | Ends one of the user&#39;s sessions. |
| [**account_sessions_revoke_others**](AccountApi.md#account_sessions_revoke_others) | **POST** /account/sessions/revoke-others | Ends every session of the user but the one of this request. |


## account_api_keys_create

> <AccountNewApiKey> account_api_keys_create(account_api_keys_create_request)

Make an API key for the user; its token is answered once. Not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
account_api_keys_create_request = ExponentialCMS::AccountApiKeysCreateRequest.new({name: 'name_example', scopes: ['scopes_example'], days: 37}) # AccountApiKeysCreateRequest | 

begin
  # Make an API key for the user; its token is answered once. Not with an API key.
  result = api_instance.account_api_keys_create(account_api_keys_create_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_api_keys_create: #{e}"
end
```

#### Using the account_api_keys_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountNewApiKey>, Integer, Hash)> account_api_keys_create_with_http_info(account_api_keys_create_request)

```ruby
begin
  # Make an API key for the user; its token is answered once. Not with an API key.
  data, status_code, headers = api_instance.account_api_keys_create_with_http_info(account_api_keys_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountNewApiKey>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_api_keys_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_api_keys_create_request** | [**AccountApiKeysCreateRequest**](AccountApiKeysCreateRequest.md) |  |  |

### Return type

[**AccountNewApiKey**](AccountNewApiKey.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## account_api_keys_list

> <AccountApiKeys> account_api_keys_list(opts)

The user's own API keys, what a new one may have.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The user's own API keys, what a new one may have.
  result = api_instance.account_api_keys_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_api_keys_list: #{e}"
end
```

#### Using the account_api_keys_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountApiKeys>, Integer, Hash)> account_api_keys_list_with_http_info(opts)

```ruby
begin
  # The user's own API keys, what a new one may have.
  data, status_code, headers = api_instance.account_api_keys_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountApiKeys>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_api_keys_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccountApiKeys**](AccountApiKeys.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_api_keys_revoke

> <AccountRevokedApiKey> account_api_keys_revoke(id)

Revoke one of the user's own API keys (also the one this request uses).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
id = 56 # Integer | 

begin
  # Revoke one of the user's own API keys (also the one this request uses).
  result = api_instance.account_api_keys_revoke(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_api_keys_revoke: #{e}"
end
```

#### Using the account_api_keys_revoke_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountRevokedApiKey>, Integer, Hash)> account_api_keys_revoke_with_http_info(id)

```ruby
begin
  # Revoke one of the user's own API keys (also the one this request uses).
  data, status_code, headers = api_instance.account_api_keys_revoke_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountRevokedApiKey>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_api_keys_revoke_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**AccountRevokedApiKey**](AccountRevokedApiKey.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_avatar_delete

> <AccountProfile> account_avatar_delete

Remove the picture; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new

begin
  # Remove the picture; published as a new version.
  result = api_instance.account_avatar_delete
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_avatar_delete: #{e}"
end
```

#### Using the account_avatar_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountProfile>, Integer, Hash)> account_avatar_delete_with_http_info

```ruby
begin
  # Remove the picture; published as a new version.
  data, status_code, headers = api_instance.account_avatar_delete_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountProfile>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_avatar_delete_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_avatar_set

> <AccountProfile> account_avatar_set(account_avatar_set_request)

A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
account_avatar_set_request = ExponentialCMS::AccountAvatarSetRequest.new({name: 'name_example', data: 'data_example'}) # AccountAvatarSetRequest | 

begin
  # A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.
  result = api_instance.account_avatar_set(account_avatar_set_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_avatar_set: #{e}"
end
```

#### Using the account_avatar_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountProfile>, Integer, Hash)> account_avatar_set_with_http_info(account_avatar_set_request)

```ruby
begin
  # A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.
  data, status_code, headers = api_instance.account_avatar_set_with_http_info(account_avatar_set_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountProfile>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_avatar_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_avatar_set_request** | [**AccountAvatarSetRequest**](AccountAvatarSetRequest.md) |  |  |

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## account_email_change

> <AccountEmailChange> account_email_change(account_email_change_request)

A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
account_email_change_request = ExponentialCMS::AccountEmailChangeRequest.new({current_password: 'current_password_example', new_email: 'new_email_example'}) # AccountEmailChangeRequest | 

begin
  # A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.
  result = api_instance.account_email_change(account_email_change_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_email_change: #{e}"
end
```

#### Using the account_email_change_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountEmailChange>, Integer, Hash)> account_email_change_with_http_info(account_email_change_request)

```ruby
begin
  # A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.
  data, status_code, headers = api_instance.account_email_change_with_http_info(account_email_change_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountEmailChange>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_email_change_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_email_change_request** | [**AccountEmailChangeRequest**](AccountEmailChangeRequest.md) |  |  |

### Return type

[**AccountEmailChange**](AccountEmailChange.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## account_gdpr_deletion_cancel

> <AccountDeletion> account_gdpr_deletion_cancel

Cancel the deletion request before it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new

begin
  # Cancel the deletion request before it is due.
  result = api_instance.account_gdpr_deletion_cancel
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_deletion_cancel: #{e}"
end
```

#### Using the account_gdpr_deletion_cancel_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountDeletion>, Integer, Hash)> account_gdpr_deletion_cancel_with_http_info

```ruby
begin
  # Cancel the deletion request before it is due.
  data, status_code, headers = api_instance.account_gdpr_deletion_cancel_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountDeletion>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_deletion_cancel_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_gdpr_deletion_request

> <AccountDeletion> account_gdpr_deletion_request(account_gdpr_deletion_request_request)

Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
account_gdpr_deletion_request_request = ExponentialCMS::AccountGdprDeletionRequestRequest.new({current_password: 'current_password_example', confirm_login: 'confirm_login_example'}) # AccountGdprDeletionRequestRequest | 

begin
  # Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.
  result = api_instance.account_gdpr_deletion_request(account_gdpr_deletion_request_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_deletion_request: #{e}"
end
```

#### Using the account_gdpr_deletion_request_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountDeletion>, Integer, Hash)> account_gdpr_deletion_request_with_http_info(account_gdpr_deletion_request_request)

```ruby
begin
  # Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.
  data, status_code, headers = api_instance.account_gdpr_deletion_request_with_http_info(account_gdpr_deletion_request_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountDeletion>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_deletion_request_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_gdpr_deletion_request_request** | [**AccountGdprDeletionRequestRequest**](AccountGdprDeletionRequestRequest.md) |  |  |

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## account_gdpr_deletion_status

> <AccountDeletion> account_gdpr_deletion_status(opts)

Whether the user asked to delete the account, and when it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Whether the user asked to delete the account, and when it is due.
  result = api_instance.account_gdpr_deletion_status(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_deletion_status: #{e}"
end
```

#### Using the account_gdpr_deletion_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountDeletion>, Integer, Hash)> account_gdpr_deletion_status_with_http_info(opts)

```ruby
begin
  # Whether the user asked to delete the account, and when it is due.
  data, status_code, headers = api_instance.account_gdpr_deletion_status_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountDeletion>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_deletion_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_gdpr_export

> <AccountExport> account_gdpr_export(opts)

The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).
  result = api_instance.account_gdpr_export(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_export: #{e}"
end
```

#### Using the account_gdpr_export_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountExport>, Integer, Hash)> account_gdpr_export_with_http_info(opts)

```ruby
begin
  # The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).
  data, status_code, headers = api_instance.account_gdpr_export_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountExport>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_gdpr_export_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccountExport**](AccountExport.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_me

> <AccountMe> account_me(opts)

The user the request acts as: login, e-mail, name, groups, how it signed in.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The user the request acts as: login, e-mail, name, groups, how it signed in.
  result = api_instance.account_me(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_me: #{e}"
end
```

#### Using the account_me_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountMe>, Integer, Hash)> account_me_with_http_info(opts)

```ruby
begin
  # The user the request acts as: login, e-mail, name, groups, how it signed in.
  data, status_code, headers = api_instance.account_me_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountMe>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_me_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccountMe**](AccountMe.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_password_change

> <AccountPasswordChanged> account_password_change(account_password_change_request)

Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
account_password_change_request = ExponentialCMS::AccountPasswordChangeRequest.new({current_password: 'current_password_example', new_password: 'new_password_example'}) # AccountPasswordChangeRequest | 

begin
  # Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.
  result = api_instance.account_password_change(account_password_change_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_password_change: #{e}"
end
```

#### Using the account_password_change_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountPasswordChanged>, Integer, Hash)> account_password_change_with_http_info(account_password_change_request)

```ruby
begin
  # Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.
  data, status_code, headers = api_instance.account_password_change_with_http_info(account_password_change_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountPasswordChanged>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_password_change_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_password_change_request** | [**AccountPasswordChangeRequest**](AccountPasswordChangeRequest.md) |  |  |

### Return type

[**AccountPasswordChanged**](AccountPasswordChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## account_preferences_get

> <AccountPreferences> account_preferences_get(opts)

The preferences of the user that the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The preferences of the user that the site opens to the API.
  result = api_instance.account_preferences_get(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_preferences_get: #{e}"
end
```

#### Using the account_preferences_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountPreferences>, Integer, Hash)> account_preferences_get_with_http_info(opts)

```ruby
begin
  # The preferences of the user that the site opens to the API.
  data, status_code, headers = api_instance.account_preferences_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountPreferences>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_preferences_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccountPreferences**](AccountPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_preferences_set

> <AccountPreference> account_preferences_set(account_preferences_set_request)

Set one preference the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
account_preferences_set_request = ExponentialCMS::AccountPreferencesSetRequest.new({name: 'name_example', value: 'value_example'}) # AccountPreferencesSetRequest | 

begin
  # Set one preference the site opens to the API.
  result = api_instance.account_preferences_set(account_preferences_set_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_preferences_set: #{e}"
end
```

#### Using the account_preferences_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountPreference>, Integer, Hash)> account_preferences_set_with_http_info(account_preferences_set_request)

```ruby
begin
  # Set one preference the site opens to the API.
  data, status_code, headers = api_instance.account_preferences_set_with_http_info(account_preferences_set_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountPreference>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_preferences_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_preferences_set_request** | [**AccountPreferencesSetRequest**](AccountPreferencesSetRequest.md) |  |  |

### Return type

[**AccountPreference**](AccountPreference.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## account_profile_get

> <AccountProfile> account_profile_get(opts)

The fields of the user's own object that the API may answer, which of them may be changed, the picture.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The fields of the user's own object that the API may answer, which of them may be changed, the picture.
  result = api_instance.account_profile_get(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_profile_get: #{e}"
end
```

#### Using the account_profile_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountProfile>, Integer, Hash)> account_profile_get_with_http_info(opts)

```ruby
begin
  # The fields of the user's own object that the API may answer, which of them may be changed, the picture.
  data, status_code, headers = api_instance.account_profile_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountProfile>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_profile_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_profile_update

> <AccountProfile> account_profile_update(account_profile_update_request)

Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
account_profile_update_request = ExponentialCMS::AccountProfileUpdateRequest.new({fields: [ExponentialCMS::AccountProfileUpdateRequestFieldsInner.new({identifier: 'identifier_example', value: 'value_example'})]}) # AccountProfileUpdateRequest | 

begin
  # Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.
  result = api_instance.account_profile_update(account_profile_update_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_profile_update: #{e}"
end
```

#### Using the account_profile_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountProfile>, Integer, Hash)> account_profile_update_with_http_info(account_profile_update_request)

```ruby
begin
  # Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.
  data, status_code, headers = api_instance.account_profile_update_with_http_info(account_profile_update_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountProfile>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_profile_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_profile_update_request** | [**AccountProfileUpdateRequest**](AccountProfileUpdateRequest.md) |  |  |

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## account_sessions_list

> <AccountSessions> account_sessions_list(opts)

The user's signed-in sessions now, the current one first.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The user's signed-in sessions now, the current one first.
  result = api_instance.account_sessions_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_sessions_list: #{e}"
end
```

#### Using the account_sessions_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountSessions>, Integer, Hash)> account_sessions_list_with_http_info(opts)

```ruby
begin
  # The user's signed-in sessions now, the current one first.
  data, status_code, headers = api_instance.account_sessions_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountSessions>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_sessions_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**AccountSessions**](AccountSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_sessions_revoke

> <AccountRevokedSessions> account_sessions_revoke(id)

Ends one of the user's sessions.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new
id = 56 # Integer | 

begin
  # Ends one of the user's sessions.
  result = api_instance.account_sessions_revoke(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_sessions_revoke: #{e}"
end
```

#### Using the account_sessions_revoke_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountRevokedSessions>, Integer, Hash)> account_sessions_revoke_with_http_info(id)

```ruby
begin
  # Ends one of the user's sessions.
  data, status_code, headers = api_instance.account_sessions_revoke_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountRevokedSessions>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_sessions_revoke_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**AccountRevokedSessions**](AccountRevokedSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## account_sessions_revoke_others

> <AccountRevokedSessions> account_sessions_revoke_others

Ends every session of the user but the one of this request.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::AccountApi.new

begin
  # Ends every session of the user but the one of this request.
  result = api_instance.account_sessions_revoke_others
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_sessions_revoke_others: #{e}"
end
```

#### Using the account_sessions_revoke_others_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AccountRevokedSessions>, Integer, Hash)> account_sessions_revoke_others_with_http_info

```ruby
begin
  # Ends every session of the user but the one of this request.
  data, status_code, headers = api_instance.account_sessions_revoke_others_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AccountRevokedSessions>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling AccountApi->account_sessions_revoke_others_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**AccountRevokedSessions**](AccountRevokedSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

