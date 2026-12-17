# ExponentialCMS::SearchApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**search_page**](SearchApi.md#search_page) | **GET** /search/page | The site&#39;s search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \&quot;Did you mean\&quot;, the page of hits and the pager&#39;s numbers, from the same engine and settings. |
| [**search_query**](SearchApi.md#search_query) | **GET** /search/query | Search: hits with highlights, filters, sort and facets. |
| [**search_saved_alert_get**](SearchApi.md#search_saved_alert_get) | **GET** /search/saved/{id}/alert | Whether a saved search of the requester has an alert, and when it last ran and told. |
| [**search_saved_alert_set**](SearchApi.md#search_saved_alert_set) | **PUT** /search/saved/{id}/alert | Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day). |
| [**search_saved_create**](SearchApi.md#search_saved_create) | **POST** /search/saved | Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name. |
| [**search_saved_delete**](SearchApi.md#search_saved_delete) | **DELETE** /search/saved/{id} | Removes a saved search of the requester. |
| [**search_saved_list**](SearchApi.md#search_saved_list) | **GET** /search/saved | The requester&#39;s saved searches. |
| [**search_saved_run**](SearchApi.md#search_saved_run) | **GET** /search/saved/{id}/run | Runs a saved search: the hits as search.query answers them. |
| [**search_similar**](SearchApi.md#search_similar) | **GET** /search/similar | Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself. |
| [**search_spell**](SearchApi.md#search_spell) | **GET** /search/spell | Spelling: the text as the engine&#39;s spell checker corrects it (ezfind); the kernel&#39;s engine has none and answers supported false. |
| [**search_suggest**](SearchApi.md#search_suggest) | **GET** /search/suggest | Type-ahead: titles of content and phrases others searched for that start like the text. |
| [**search_top**](SearchApi.md#search_top) | **GET** /search/top | The phrases searched for most, with how many hits they got on average. |


## search_page

> <SearchPage> search_page(opts)

The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
opts = {
  path: 'path_example', # String | The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.
  result = api_instance.search_page(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_page: #{e}"
end
```

#### Using the search_page_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchPage>, Integer, Hash)> search_page_with_http_info(opts)

```ruby
begin
  # The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.
  data, status_code, headers = api_instance.search_page_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchPage>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_page_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page. | [optional][default to &#39;&#39;] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchPage**](SearchPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_query

> <SearchResults> search_query(opts)

Search: hits with highlights, filters, sort and facets.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
opts = {
  q: 'q_example', # String | The text; empty finds everything the filters allow.
  classes: ['inner_example'], # Array<String> | Class identifiers.
  subtree: [37], # Array<Integer> | Node ids: only below these.
  sections: [37], # Array<Integer> | Section ids.
  published_after: 'published_after_example', # String | ISO 8601 date or time.
  published_before: 'published_before_example', # String | ISO 8601 date or time.
  language: 'language_example', # String | 
  sort: 'relevance', # String | 
  facets: ['class'], # Array<String> | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Search: hits with highlights, filters, sort and facets.
  result = api_instance.search_query(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_query: #{e}"
end
```

#### Using the search_query_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchResults>, Integer, Hash)> search_query_with_http_info(opts)

```ruby
begin
  # Search: hits with highlights, filters, sort and facets.
  data, status_code, headers = api_instance.search_query_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchResults>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_query_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** | The text; empty finds everything the filters allow. | [optional] |
| **classes** | [**Array&lt;String&gt;**](String.md) | Class identifiers. | [optional] |
| **subtree** | [**Array&lt;Integer&gt;**](Integer.md) | Node ids: only below these. | [optional] |
| **sections** | [**Array&lt;Integer&gt;**](Integer.md) | Section ids. | [optional] |
| **published_after** | **String** | ISO 8601 date or time. | [optional] |
| **published_before** | **String** | ISO 8601 date or time. | [optional] |
| **language** | **String** |  | [optional] |
| **sort** | **String** |  | [optional][default to &#39;relevance&#39;] |
| **facets** | [**Array&lt;String&gt;**](String.md) |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 10] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchResults**](SearchResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_saved_alert_get

> <SearchSavedAlert> search_saved_alert_get(id, opts)

Whether a saved search of the requester has an alert, and when it last ran and told.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Whether a saved search of the requester has an alert, and when it last ran and told.
  result = api_instance.search_saved_alert_get(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_alert_get: #{e}"
end
```

#### Using the search_saved_alert_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSavedAlert>, Integer, Hash)> search_saved_alert_get_with_http_info(id, opts)

```ruby
begin
  # Whether a saved search of the requester has an alert, and when it last ran and told.
  data, status_code, headers = api_instance.search_saved_alert_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSavedAlert>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_alert_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchSavedAlert**](SearchSavedAlert.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_saved_alert_set

> <SearchSavedAlert> search_saved_alert_set(id, search_saved_alert_set_request)

Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
id = 56 # Integer | 
search_saved_alert_set_request = ExponentialCMS::SearchSavedAlertSetRequest.new({enabled: false}) # SearchSavedAlertSetRequest | 

begin
  # Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
  result = api_instance.search_saved_alert_set(id, search_saved_alert_set_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_alert_set: #{e}"
end
```

#### Using the search_saved_alert_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSavedAlert>, Integer, Hash)> search_saved_alert_set_with_http_info(id, search_saved_alert_set_request)

```ruby
begin
  # Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
  data, status_code, headers = api_instance.search_saved_alert_set_with_http_info(id, search_saved_alert_set_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSavedAlert>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_alert_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **search_saved_alert_set_request** | [**SearchSavedAlertSetRequest**](SearchSavedAlertSetRequest.md) |  |  |

### Return type

[**SearchSavedAlert**](SearchSavedAlert.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## search_saved_create

> <SearchSaved> search_saved_create(search_saved_create_request)

Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
search_saved_create_request = ExponentialCMS::SearchSavedCreateRequest.new({q: 'q_example'}) # SearchSavedCreateRequest | 

begin
  # Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
  result = api_instance.search_saved_create(search_saved_create_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_create: #{e}"
end
```

#### Using the search_saved_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSaved>, Integer, Hash)> search_saved_create_with_http_info(search_saved_create_request)

```ruby
begin
  # Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
  data, status_code, headers = api_instance.search_saved_create_with_http_info(search_saved_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSaved>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **search_saved_create_request** | [**SearchSavedCreateRequest**](SearchSavedCreateRequest.md) |  |  |

### Return type

[**SearchSaved**](SearchSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## search_saved_delete

> <SearchSavedRemoved> search_saved_delete(id)

Removes a saved search of the requester.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
id = 56 # Integer | 

begin
  # Removes a saved search of the requester.
  result = api_instance.search_saved_delete(id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_delete: #{e}"
end
```

#### Using the search_saved_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSavedRemoved>, Integer, Hash)> search_saved_delete_with_http_info(id)

```ruby
begin
  # Removes a saved search of the requester.
  data, status_code, headers = api_instance.search_saved_delete_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSavedRemoved>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |

### Return type

[**SearchSavedRemoved**](SearchSavedRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_saved_list

> <SearchSavedList> search_saved_list(opts)

The requester's saved searches.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The requester's saved searches.
  result = api_instance.search_saved_list(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_list: #{e}"
end
```

#### Using the search_saved_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSavedList>, Integer, Hash)> search_saved_list_with_http_info(opts)

```ruby
begin
  # The requester's saved searches.
  data, status_code, headers = api_instance.search_saved_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSavedList>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchSavedList**](SearchSavedList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_saved_run

> <SearchResults> search_saved_run(id, opts)

Runs a saved search: the hits as search.query answers them.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
id = 56 # Integer | 
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Runs a saved search: the hits as search.query answers them.
  result = api_instance.search_saved_run(id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_run: #{e}"
end
```

#### Using the search_saved_run_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchResults>, Integer, Hash)> search_saved_run_with_http_info(id, opts)

```ruby
begin
  # Runs a saved search: the hits as search.query answers them.
  data, status_code, headers = api_instance.search_saved_run_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchResults>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_saved_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **Integer** |  |  |
| **limit** | **Integer** |  | [optional][default to 10] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchResults**](SearchResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_similar

> <SearchSimilar> search_similar(node_id, opts)

Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
node_id = 56 # Integer | 
opts = {
  classes: ['inner_example'], # Array<String> | Class identifiers; default: every class the contract shows the requester.
  same_class: true, # Boolean | true: only content of the location's class.
  limit: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
  result = api_instance.search_similar(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_similar: #{e}"
end
```

#### Using the search_similar_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSimilar>, Integer, Hash)> search_similar_with_http_info(node_id, opts)

```ruby
begin
  # Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
  data, status_code, headers = api_instance.search_similar_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSimilar>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_similar_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **classes** | [**Array&lt;String&gt;**](String.md) | Class identifiers; default: every class the contract shows the requester. | [optional] |
| **same_class** | **Boolean** | true: only content of the location&#39;s class. | [optional] |
| **limit** | **Integer** |  | [optional][default to 5] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchSimilar**](SearchSimilar.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_spell

> <SearchSpelling> search_spell(q, opts)

Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
q = 'q_example' # String | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.
  result = api_instance.search_spell(q, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_spell: #{e}"
end
```

#### Using the search_spell_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSpelling>, Integer, Hash)> search_spell_with_http_info(q, opts)

```ruby
begin
  # Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.
  data, status_code, headers = api_instance.search_spell_with_http_info(q, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSpelling>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_spell_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchSpelling**](SearchSpelling.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_suggest

> <SearchSuggestions> search_suggest(q, opts)

Type-ahead: titles of content and phrases others searched for that start like the text.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
q = 'q_example' # String | 
opts = {
  limit: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Type-ahead: titles of content and phrases others searched for that start like the text.
  result = api_instance.search_suggest(q, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_suggest: #{e}"
end
```

#### Using the search_suggest_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchSuggestions>, Integer, Hash)> search_suggest_with_http_info(q, opts)

```ruby
begin
  # Type-ahead: titles of content and phrases others searched for that start like the text.
  data, status_code, headers = api_instance.search_suggest_with_http_info(q, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchSuggestions>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_suggest_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** |  |  |
| **limit** | **Integer** |  | [optional][default to 6] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchSuggestions**](SearchSuggestions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## search_top

> <SearchTopPhrases> search_top(opts)

The phrases searched for most, with how many hits they got on average.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::SearchApi.new
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  zero_hits: true, # Boolean | true: only phrases that found nothing (content to write).
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The phrases searched for most, with how many hits they got on average.
  result = api_instance.search_top(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_top: #{e}"
end
```

#### Using the search_top_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchTopPhrases>, Integer, Hash)> search_top_with_http_info(opts)

```ruby
begin
  # The phrases searched for most, with how many hits they got on average.
  data, status_code, headers = api_instance.search_top_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchTopPhrases>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling SearchApi->search_top_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 20] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **zero_hits** | **Boolean** | true: only phrases that found nothing (content to write). | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**SearchTopPhrases**](SearchTopPhrases.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

