# ExponentialCMS::ObjectsApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**objects_relations**](ObjectsApi.md#objects_relations) | **GET** /objects/relations/{objectId} | The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute). |
| [**objects_relations_add**](ObjectsApi.md#objects_relations_add) | **POST** /objects/relations/{objectId}/drafts/{version}/add | Relates objects to the requester&#39;s own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped. |
| [**objects_relations_remove**](ObjectsApi.md#objects_relations_remove) | **POST** /objects/relations/{objectId}/drafts/{version}/remove | Takes common relations off the requester&#39;s own draft, as Remove of the edit form&#39;s related objects; relations from the fields (embed, link, attribute) stay. |
| [**objects_sections**](ObjectsApi.md#objects_sections) | **GET** /objects/sections | The sections of the installation. |
| [**objects_sections_assign**](ObjectsApi.md#objects_sections_assign) | **POST** /objects/sections/{sectionId}/assign | Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does. |
| [**objects_states**](ObjectsApi.md#objects_states) | **GET** /objects/states/{objectId} | The object&#39;s state in each state group. |
| [**objects_states_set**](ObjectsApi.md#objects_states_set) | **PUT** /objects/states/{objectId} | Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign. |
| [**objects_trash**](ObjectsApi.md#objects_trash) | **GET** /objects/trash | The trash, newest first, by words in the name. |
| [**objects_trash_purge**](ObjectsApi.md#objects_trash_purge) | **POST** /objects/trash/purge | Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched. |
| [**objects_trash_restore**](ObjectsApi.md#objects_trash_restore) | **POST** /objects/trash/{objectId}/restore | Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does. |


## objects_relations

> <ObjectsRelations> objects_relations(content_object_id, opts)

The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
content_object_id = 56 # Integer | 
opts = {
  direction: 'out', # String | 
  limit: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
  result = api_instance.objects_relations(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_relations: #{e}"
end
```

#### Using the objects_relations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsRelations>, Integer, Hash)> objects_relations_with_http_info(content_object_id, opts)

```ruby
begin
  # The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
  data, status_code, headers = api_instance.objects_relations_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsRelations>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_relations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **direction** | **String** |  | [optional][default to &#39;both&#39;] |
| **limit** | **Integer** |  | [optional][default to 50] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ObjectsRelations**](ObjectsRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## objects_relations_add

> <ObjectsDraftRelations> objects_relations_add(content_object_id, version, objects_relations_add_request)

Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
objects_relations_add_request = ExponentialCMS::ObjectsRelationsAddRequest.new({object_ids: [37]}) # ObjectsRelationsAddRequest | 

begin
  # Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
  result = api_instance.objects_relations_add(content_object_id, version, objects_relations_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_relations_add: #{e}"
end
```

#### Using the objects_relations_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsDraftRelations>, Integer, Hash)> objects_relations_add_with_http_info(content_object_id, version, objects_relations_add_request)

```ruby
begin
  # Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
  data, status_code, headers = api_instance.objects_relations_add_with_http_info(content_object_id, version, objects_relations_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsDraftRelations>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_relations_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **objects_relations_add_request** | [**ObjectsRelationsAddRequest**](ObjectsRelationsAddRequest.md) |  |  |

### Return type

[**ObjectsDraftRelations**](ObjectsDraftRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## objects_relations_remove

> <ObjectsDraftRelations> objects_relations_remove(content_object_id, version, objects_relations_remove_request)

Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
content_object_id = 56 # Integer | 
version = 56 # Integer | 
objects_relations_remove_request = ExponentialCMS::ObjectsRelationsRemoveRequest.new({object_ids: [37]}) # ObjectsRelationsRemoveRequest | 

begin
  # Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.
  result = api_instance.objects_relations_remove(content_object_id, version, objects_relations_remove_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_relations_remove: #{e}"
end
```

#### Using the objects_relations_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsDraftRelations>, Integer, Hash)> objects_relations_remove_with_http_info(content_object_id, version, objects_relations_remove_request)

```ruby
begin
  # Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.
  data, status_code, headers = api_instance.objects_relations_remove_with_http_info(content_object_id, version, objects_relations_remove_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsDraftRelations>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_relations_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **version** | **Integer** |  |  |
| **objects_relations_remove_request** | [**ObjectsRelationsRemoveRequest**](ObjectsRelationsRemoveRequest.md) |  |  |

### Return type

[**ObjectsDraftRelations**](ObjectsDraftRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## objects_sections

> <ObjectsSections> objects_sections(opts)

The sections of the installation.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The sections of the installation.
  result = api_instance.objects_sections(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_sections: #{e}"
end
```

#### Using the objects_sections_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsSections>, Integer, Hash)> objects_sections_with_http_info(opts)

```ruby
begin
  # The sections of the installation.
  data, status_code, headers = api_instance.objects_sections_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsSections>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_sections_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ObjectsSections**](ObjectsSections.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## objects_sections_assign

> <ObjectsSectionAssigned> objects_sections_assign(section_id, objects_sections_assign_request)

Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
section_id = 56 # Integer | 
objects_sections_assign_request = ExponentialCMS::ObjectsSectionsAssignRequest.new({node_id: 37}) # ObjectsSectionsAssignRequest | 

begin
  # Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
  result = api_instance.objects_sections_assign(section_id, objects_sections_assign_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_sections_assign: #{e}"
end
```

#### Using the objects_sections_assign_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsSectionAssigned>, Integer, Hash)> objects_sections_assign_with_http_info(section_id, objects_sections_assign_request)

```ruby
begin
  # Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
  data, status_code, headers = api_instance.objects_sections_assign_with_http_info(section_id, objects_sections_assign_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsSectionAssigned>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_sections_assign_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **section_id** | **Integer** |  |  |
| **objects_sections_assign_request** | [**ObjectsSectionsAssignRequest**](ObjectsSectionsAssignRequest.md) |  |  |

### Return type

[**ObjectsSectionAssigned**](ObjectsSectionAssigned.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## objects_states

> <ObjectsStates> objects_states(content_object_id, opts)

The object's state in each state group.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
content_object_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The object's state in each state group.
  result = api_instance.objects_states(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_states: #{e}"
end
```

#### Using the objects_states_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsStates>, Integer, Hash)> objects_states_with_http_info(content_object_id, opts)

```ruby
begin
  # The object's state in each state group.
  data, status_code, headers = api_instance.objects_states_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsStates>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_states_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ObjectsStates**](ObjectsStates.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## objects_states_set

> <ObjectsStatesSet> objects_states_set(content_object_id, objects_states_set_request)

Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
content_object_id = 56 # Integer | 
objects_states_set_request = ExponentialCMS::ObjectsStatesSetRequest.new({states: ['states_example']}) # ObjectsStatesSetRequest | 

begin
  # Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
  result = api_instance.objects_states_set(content_object_id, objects_states_set_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_states_set: #{e}"
end
```

#### Using the objects_states_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsStatesSet>, Integer, Hash)> objects_states_set_with_http_info(content_object_id, objects_states_set_request)

```ruby
begin
  # Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
  data, status_code, headers = api_instance.objects_states_set_with_http_info(content_object_id, objects_states_set_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsStatesSet>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_states_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **objects_states_set_request** | [**ObjectsStatesSetRequest**](ObjectsStatesSetRequest.md) |  |  |

### Return type

[**ObjectsStatesSet**](ObjectsStatesSet.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## objects_trash

> <ObjectsTrash> objects_trash(opts)

The trash, newest first, by words in the name.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
opts = {
  q: 'q_example', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The trash, newest first, by words in the name.
  result = api_instance.objects_trash(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_trash: #{e}"
end
```

#### Using the objects_trash_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsTrash>, Integer, Hash)> objects_trash_with_http_info(opts)

```ruby
begin
  # The trash, newest first, by words in the name.
  data, status_code, headers = api_instance.objects_trash_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsTrash>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_trash_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**ObjectsTrash**](ObjectsTrash.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## objects_trash_purge

> <ObjectsPurged> objects_trash_purge(objects_trash_purge_request)

Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
objects_trash_purge_request = ExponentialCMS::ObjectsTrashPurgeRequest.new({object_ids: [37]}) # ObjectsTrashPurgeRequest | 

begin
  # Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
  result = api_instance.objects_trash_purge(objects_trash_purge_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_trash_purge: #{e}"
end
```

#### Using the objects_trash_purge_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsPurged>, Integer, Hash)> objects_trash_purge_with_http_info(objects_trash_purge_request)

```ruby
begin
  # Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
  data, status_code, headers = api_instance.objects_trash_purge_with_http_info(objects_trash_purge_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsPurged>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_trash_purge_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **objects_trash_purge_request** | [**ObjectsTrashPurgeRequest**](ObjectsTrashPurgeRequest.md) |  |  |

### Return type

[**ObjectsPurged**](ObjectsPurged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## objects_trash_restore

> <ObjectsRestored> objects_trash_restore(content_object_id, opts)

Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::ObjectsApi.new
content_object_id = 56 # Integer | 
opts = {
  objects_trash_restore_request: ExponentialCMS::ObjectsTrashRestoreRequest.new # ObjectsTrashRestoreRequest | 
}

begin
  # Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.
  result = api_instance.objects_trash_restore(content_object_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_trash_restore: #{e}"
end
```

#### Using the objects_trash_restore_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ObjectsRestored>, Integer, Hash)> objects_trash_restore_with_http_info(content_object_id, opts)

```ruby
begin
  # Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.
  data, status_code, headers = api_instance.objects_trash_restore_with_http_info(content_object_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ObjectsRestored>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling ObjectsApi->objects_trash_restore_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **content_object_id** | **Integer** |  |  |
| **objects_trash_restore_request** | [**ObjectsTrashRestoreRequest**](ObjectsTrashRestoreRequest.md) |  | [optional] |

### Return type

[**ObjectsRestored**](ObjectsRestored.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

