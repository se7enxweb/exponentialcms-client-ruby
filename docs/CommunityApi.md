# ExponentialCMS::CommunityApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**community_comments_add**](CommunityApi.md#community_comments_add) | **POST** /community/comments | Comments on a node, as the requester (anonymous when the anonymous role may). |
| [**community_comments_list**](CommunityApi.md#community_comments_list) | **GET** /community/comments | The comments below a node, oldest or newest first. |
| [**community_comments_moderate**](CommunityApi.md#community_comments_moderate) | **POST** /community/comments/{nodeId}/moderate | Hides or reveals a comment or a review (moderation). |
| [**community_polls_results**](CommunityApi.md#community_polls_results) | **GET** /community/polls/{nodeId}/results | The votes of a poll per choice; vote with forms.submit. |
| [**community_reviews_add**](CommunityApi.md#community_reviews_add) | **POST** /community/reviews | Reviews a product: the fields of the review class, rating 1 to 5. |
| [**community_reviews_list**](CommunityApi.md#community_reviews_list) | **GET** /community/reviews | The reviews of a product, newest first, with the average and the stars. |


## community_comments_add

> <CommunityEntry> community_comments_add(community_comments_add_request)

Comments on a node, as the requester (anonymous when the anonymous role may).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommunityApi.new
community_comments_add_request = ExponentialCMS::CommunityCommentsAddRequest.new({node_id: 37, fields: 3.56}) # CommunityCommentsAddRequest | 

begin
  # Comments on a node, as the requester (anonymous when the anonymous role may).
  result = api_instance.community_comments_add(community_comments_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_comments_add: #{e}"
end
```

#### Using the community_comments_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommunityEntry>, Integer, Hash)> community_comments_add_with_http_info(community_comments_add_request)

```ruby
begin
  # Comments on a node, as the requester (anonymous when the anonymous role may).
  data, status_code, headers = api_instance.community_comments_add_with_http_info(community_comments_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommunityEntry>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_comments_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **community_comments_add_request** | [**CommunityCommentsAddRequest**](CommunityCommentsAddRequest.md) |  |  |

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## community_comments_list

> <CommunityEntries> community_comments_list(node_id, opts)

The comments below a node, oldest or newest first.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommunityApi.new
node_id = 56 # Integer | 
opts = {
  order: 'oldest', # String | 
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The comments below a node, oldest or newest first.
  result = api_instance.community_comments_list(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_comments_list: #{e}"
end
```

#### Using the community_comments_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommunityEntries>, Integer, Hash)> community_comments_list_with_http_info(node_id, opts)

```ruby
begin
  # The comments below a node, oldest or newest first.
  data, status_code, headers = api_instance.community_comments_list_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommunityEntries>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_comments_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **order** | **String** |  | [optional][default to &#39;oldest&#39;] |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommunityEntries**](CommunityEntries.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## community_comments_moderate

> <CommunityEntry> community_comments_moderate(node_id, community_comments_moderate_request)

Hides or reveals a comment or a review (moderation).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommunityApi.new
node_id = 56 # Integer | 
community_comments_moderate_request = ExponentialCMS::CommunityCommentsModerateRequest.new({action: 'hide'}) # CommunityCommentsModerateRequest | 

begin
  # Hides or reveals a comment or a review (moderation).
  result = api_instance.community_comments_moderate(node_id, community_comments_moderate_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_comments_moderate: #{e}"
end
```

#### Using the community_comments_moderate_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommunityEntry>, Integer, Hash)> community_comments_moderate_with_http_info(node_id, community_comments_moderate_request)

```ruby
begin
  # Hides or reveals a comment or a review (moderation).
  data, status_code, headers = api_instance.community_comments_moderate_with_http_info(node_id, community_comments_moderate_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommunityEntry>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_comments_moderate_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **community_comments_moderate_request** | [**CommunityCommentsModerateRequest**](CommunityCommentsModerateRequest.md) |  |  |

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## community_polls_results

> <CommunityPollResults> community_polls_results(node_id, opts)

The votes of a poll per choice; vote with forms.submit.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommunityApi.new
node_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The votes of a poll per choice; vote with forms.submit.
  result = api_instance.community_polls_results(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_polls_results: #{e}"
end
```

#### Using the community_polls_results_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommunityPollResults>, Integer, Hash)> community_polls_results_with_http_info(node_id, opts)

```ruby
begin
  # The votes of a poll per choice; vote with forms.submit.
  data, status_code, headers = api_instance.community_polls_results_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommunityPollResults>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_polls_results_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommunityPollResults**](CommunityPollResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## community_reviews_add

> <CommunityEntry> community_reviews_add(community_reviews_add_request)

Reviews a product: the fields of the review class, rating 1 to 5.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommunityApi.new
community_reviews_add_request = ExponentialCMS::CommunityReviewsAddRequest.new({node_id: 37, fields: 3.56}) # CommunityReviewsAddRequest | 

begin
  # Reviews a product: the fields of the review class, rating 1 to 5.
  result = api_instance.community_reviews_add(community_reviews_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_reviews_add: #{e}"
end
```

#### Using the community_reviews_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommunityEntry>, Integer, Hash)> community_reviews_add_with_http_info(community_reviews_add_request)

```ruby
begin
  # Reviews a product: the fields of the review class, rating 1 to 5.
  data, status_code, headers = api_instance.community_reviews_add_with_http_info(community_reviews_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommunityEntry>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_reviews_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **community_reviews_add_request** | [**CommunityReviewsAddRequest**](CommunityReviewsAddRequest.md) |  |  |

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## community_reviews_list

> <CommunityReviews> community_reviews_list(node_id, opts)

The reviews of a product, newest first, with the average and the stars.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommunityApi.new
node_id = 56 # Integer | 
opts = {
  limit: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The reviews of a product, newest first, with the average and the stars.
  result = api_instance.community_reviews_list(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_reviews_list: #{e}"
end
```

#### Using the community_reviews_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommunityReviews>, Integer, Hash)> community_reviews_list_with_http_info(node_id, opts)

```ruby
begin
  # The reviews of a product, newest first, with the average and the stars.
  data, status_code, headers = api_instance.community_reviews_list_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommunityReviews>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommunityApi->community_reviews_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **limit** | **Integer** |  | [optional][default to 25] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommunityReviews**](CommunityReviews.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

