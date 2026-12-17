# ExponentialCMS::CommerceApi

All URIs are relative to *http://localhost*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**commerce_basket_add**](CommerceApi.md#commerce_basket_add) | **POST** /commerce/basket/lines | Puts a product into the basket, with its options, as the shop&#39;s add-to-basket does (workflows included). |
| [**commerce_basket_create**](CommerceApi.md#commerce_basket_create) | **POST** /commerce/basket | A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs. |
| [**commerce_basket_get**](CommerceApi.md#commerce_basket_get) | **GET** /commerce/basket | The basket with its lines, VAT per rate, shipping and totals. |
| [**commerce_basket_remove**](CommerceApi.md#commerce_basket_remove) | **DELETE** /commerce/basket/lines/{lineId} | Removes a line. |
| [**commerce_basket_update**](CommerceApi.md#commerce_basket_update) | **PATCH** /commerce/basket/lines/{lineId} | Sets the quantity of a line (0 removes it), or its options (the line is put in again with them). |
| [**commerce_checkout_cancel**](CommerceApi.md#commerce_checkout_cancel) | **POST** /commerce/checkout/cancel | Drops the temporary order: the basket is the buyer&#39;s again. |
| [**commerce_checkout_confirm**](CommerceApi.md#commerce_checkout_confirm) | **POST** /commerce/checkout/confirm | Runs the shop&#39;s checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback. |
| [**commerce_checkout_start**](CommerceApi.md#commerce_checkout_start) | **POST** /commerce/checkout | Makes the temporary order of the basket with the buyer&#39;s account and address, and the shop&#39;s confirm step (shipping, discounts): nothing is charged. |
| [**commerce_order**](CommerceApi.md#commerce_order) | **GET** /commerce/orders/{orderId} | One of the requester&#39;s orders with its lines, extra items and status history. |
| [**commerce_orders**](CommerceApi.md#commerce_orders) | **GET** /commerce/orders | The requester&#39;s orders, newest first (archived ones too). |
| [**commerce_product**](CommerceApi.md#commerce_product) | **GET** /commerce/products/{nodeId} | One product with its price, fields and the options a buyer chooses. |
| [**commerce_products**](CommerceApi.md#commerce_products) | **GET** /commerce/products | Products below a node (all products by default), by name or newest first, or by words in name, number and description. |
| [**commerce_wishlist_add**](CommerceApi.md#commerce_wishlist_add) | **POST** /commerce/wishlist/items | Puts a product on the wish list (once). |
| [**commerce_wishlist_get**](CommerceApi.md#commerce_wishlist_get) | **GET** /commerce/wishlist | The requester&#39;s wish list with the products&#39; prices now. |
| [**commerce_wishlist_remove**](CommerceApi.md#commerce_wishlist_remove) | **DELETE** /commerce/wishlist/items/{itemId} | Takes an item off the wish list. |


## commerce_basket_add

> <CommerceBasket> commerce_basket_add(commerce_basket_add_request)

Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
commerce_basket_add_request = ExponentialCMS::CommerceBasketAddRequest.new({node_id: 37}) # CommerceBasketAddRequest | 

begin
  # Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).
  result = api_instance.commerce_basket_add(commerce_basket_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_add: #{e}"
end
```

#### Using the commerce_basket_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceBasket>, Integer, Hash)> commerce_basket_add_with_http_info(commerce_basket_add_request)

```ruby
begin
  # Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).
  data, status_code, headers = api_instance.commerce_basket_add_with_http_info(commerce_basket_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceBasket>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **commerce_basket_add_request** | [**CommerceBasketAddRequest**](CommerceBasketAddRequest.md) |  |  |

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## commerce_basket_create

> <CommerceBasket> commerce_basket_create

A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new

begin
  # A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
  result = api_instance.commerce_basket_create
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_create: #{e}"
end
```

#### Using the commerce_basket_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceBasket>, Integer, Hash)> commerce_basket_create_with_http_info

```ruby
begin
  # A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
  data, status_code, headers = api_instance.commerce_basket_create_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceBasket>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_create_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_basket_get

> <CommerceBasket> commerce_basket_get(opts)

The basket with its lines, VAT per rate, shipping and totals.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The basket with its lines, VAT per rate, shipping and totals.
  result = api_instance.commerce_basket_get(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_get: #{e}"
end
```

#### Using the commerce_basket_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceBasket>, Integer, Hash)> commerce_basket_get_with_http_info(opts)

```ruby
begin
  # The basket with its lines, VAT per rate, shipping and totals.
  data, status_code, headers = api_instance.commerce_basket_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceBasket>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_basket_remove

> <CommerceBasket> commerce_basket_remove(line_id)

Removes a line.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
line_id = 56 # Integer | 

begin
  # Removes a line.
  result = api_instance.commerce_basket_remove(line_id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_remove: #{e}"
end
```

#### Using the commerce_basket_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceBasket>, Integer, Hash)> commerce_basket_remove_with_http_info(line_id)

```ruby
begin
  # Removes a line.
  data, status_code, headers = api_instance.commerce_basket_remove_with_http_info(line_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceBasket>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **line_id** | **Integer** |  |  |

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_basket_update

> <CommerceBasket> commerce_basket_update(line_id, opts)

Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
line_id = 56 # Integer | 
opts = {
  commerce_basket_update_request: ExponentialCMS::CommerceBasketUpdateRequest.new # CommerceBasketUpdateRequest | 
}

begin
  # Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
  result = api_instance.commerce_basket_update(line_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_update: #{e}"
end
```

#### Using the commerce_basket_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceBasket>, Integer, Hash)> commerce_basket_update_with_http_info(line_id, opts)

```ruby
begin
  # Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
  data, status_code, headers = api_instance.commerce_basket_update_with_http_info(line_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceBasket>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_basket_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **line_id** | **Integer** |  |  |
| **commerce_basket_update_request** | [**CommerceBasketUpdateRequest**](CommerceBasketUpdateRequest.md) |  | [optional] |

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## commerce_checkout_cancel

> <CommerceBasket> commerce_checkout_cancel

Drops the temporary order: the basket is the buyer's again.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new

begin
  # Drops the temporary order: the basket is the buyer's again.
  result = api_instance.commerce_checkout_cancel
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_checkout_cancel: #{e}"
end
```

#### Using the commerce_checkout_cancel_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceBasket>, Integer, Hash)> commerce_checkout_cancel_with_http_info

```ruby
begin
  # Drops the temporary order: the basket is the buyer's again.
  data, status_code, headers = api_instance.commerce_checkout_cancel_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceBasket>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_checkout_cancel_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_checkout_confirm

> <CommerceCheckout> commerce_checkout_confirm

Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new

begin
  # Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
  result = api_instance.commerce_checkout_confirm
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_checkout_confirm: #{e}"
end
```

#### Using the commerce_checkout_confirm_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceCheckout>, Integer, Hash)> commerce_checkout_confirm_with_http_info

```ruby
begin
  # Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
  data, status_code, headers = api_instance.commerce_checkout_confirm_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceCheckout>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_checkout_confirm_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**CommerceCheckout**](CommerceCheckout.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_checkout_start

> <CommerceCheckout> commerce_checkout_start(commerce_checkout_start_request)

Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
commerce_checkout_start_request = ExponentialCMS::CommerceCheckoutStartRequest.new({first_name: 'first_name_example', last_name: 'last_name_example', email: 'email_example'}) # CommerceCheckoutStartRequest | 

begin
  # Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.
  result = api_instance.commerce_checkout_start(commerce_checkout_start_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_checkout_start: #{e}"
end
```

#### Using the commerce_checkout_start_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceCheckout>, Integer, Hash)> commerce_checkout_start_with_http_info(commerce_checkout_start_request)

```ruby
begin
  # Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.
  data, status_code, headers = api_instance.commerce_checkout_start_with_http_info(commerce_checkout_start_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceCheckout>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_checkout_start_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **commerce_checkout_start_request** | [**CommerceCheckoutStartRequest**](CommerceCheckoutStartRequest.md) |  |  |

### Return type

[**CommerceCheckout**](CommerceCheckout.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## commerce_order

> <CommerceOrderDetail> commerce_order(order_id, opts)

One of the requester's orders with its lines, extra items and status history.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
order_id = 56 # Integer | 
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One of the requester's orders with its lines, extra items and status history.
  result = api_instance.commerce_order(order_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_order: #{e}"
end
```

#### Using the commerce_order_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceOrderDetail>, Integer, Hash)> commerce_order_with_http_info(order_id, opts)

```ruby
begin
  # One of the requester's orders with its lines, extra items and status history.
  data, status_code, headers = api_instance.commerce_order_with_http_info(order_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceOrderDetail>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_order_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **Integer** |  |  |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommerceOrderDetail**](CommerceOrderDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_orders

> <CommerceOrders> commerce_orders(opts)

The requester's orders, newest first (archived ones too).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The requester's orders, newest first (archived ones too).
  result = api_instance.commerce_orders(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_orders: #{e}"
end
```

#### Using the commerce_orders_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceOrders>, Integer, Hash)> commerce_orders_with_http_info(opts)

```ruby
begin
  # The requester's orders, newest first (archived ones too).
  data, status_code, headers = api_instance.commerce_orders_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceOrders>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_orders_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommerceOrders**](CommerceOrders.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_product

> <CommerceProductDetail> commerce_product(node_id, opts)

One product with its price, fields and the options a buyer chooses.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
node_id = 56 # Integer | 
opts = {
  currency: 'currency_example', # String | Also the price in this currency (ISO 4217), by the currency table.
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # One product with its price, fields and the options a buyer chooses.
  result = api_instance.commerce_product(node_id, opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_product: #{e}"
end
```

#### Using the commerce_product_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceProductDetail>, Integer, Hash)> commerce_product_with_http_info(node_id, opts)

```ruby
begin
  # One product with its price, fields and the options a buyer chooses.
  data, status_code, headers = api_instance.commerce_product_with_http_info(node_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceProductDetail>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_product_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node_id** | **Integer** |  |  |
| **currency** | **String** | Also the price in this currency (ISO 4217), by the currency table. | [optional] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommerceProductDetail**](CommerceProductDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_products

> <CommerceProducts> commerce_products(opts)

Products below a node (all products by default), by name or newest first, or by words in name, number and description.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
opts = {
  parent_node_id: 56, # Integer | 
  q: 'q_example', # String | 
  sort: 'name', # String | 
  currency: 'currency_example', # String | Also the price in this currency (ISO 4217), by the currency table.
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # Products below a node (all products by default), by name or newest first, or by words in name, number and description.
  result = api_instance.commerce_products(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_products: #{e}"
end
```

#### Using the commerce_products_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceProducts>, Integer, Hash)> commerce_products_with_http_info(opts)

```ruby
begin
  # Products below a node (all products by default), by name or newest first, or by words in name, number and description.
  data, status_code, headers = api_instance.commerce_products_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceProducts>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_products_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **parent_node_id** | **Integer** |  | [optional][default to 1] |
| **q** | **String** |  | [optional] |
| **sort** | **String** |  | [optional][default to &#39;name&#39;] |
| **currency** | **String** | Also the price in this currency (ISO 4217), by the currency table. | [optional] |
| **limit** | **Integer** |  | [optional][default to 25] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommerceProducts**](CommerceProducts.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_wishlist_add

> <CommerceWishlist> commerce_wishlist_add(commerce_wishlist_add_request)

Puts a product on the wish list (once).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
commerce_wishlist_add_request = ExponentialCMS::CommerceWishlistAddRequest.new({node_id: 37}) # CommerceWishlistAddRequest | 

begin
  # Puts a product on the wish list (once).
  result = api_instance.commerce_wishlist_add(commerce_wishlist_add_request)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_wishlist_add: #{e}"
end
```

#### Using the commerce_wishlist_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceWishlist>, Integer, Hash)> commerce_wishlist_add_with_http_info(commerce_wishlist_add_request)

```ruby
begin
  # Puts a product on the wish list (once).
  data, status_code, headers = api_instance.commerce_wishlist_add_with_http_info(commerce_wishlist_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceWishlist>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_wishlist_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **commerce_wishlist_add_request** | [**CommerceWishlistAddRequest**](CommerceWishlistAddRequest.md) |  |  |

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json


## commerce_wishlist_get

> <CommerceWishlist> commerce_wishlist_get(opts)

The requester's wish list with the products' prices now.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
opts = {
  if_none_match: 'if_none_match_example' # String | The ETag of an answer the client has: 304 when it is still current.
}

begin
  # The requester's wish list with the products' prices now.
  result = api_instance.commerce_wishlist_get(opts)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_wishlist_get: #{e}"
end
```

#### Using the commerce_wishlist_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceWishlist>, Integer, Hash)> commerce_wishlist_get_with_http_info(opts)

```ruby
begin
  # The requester's wish list with the products' prices now.
  data, status_code, headers = api_instance.commerce_wishlist_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceWishlist>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_wishlist_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **if_none_match** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] |

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json


## commerce_wishlist_remove

> <CommerceWishlist> commerce_wishlist_remove(item_id)

Takes an item off the wish list.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Examples

```ruby
require 'time'
require 'exponentialcms-client'
# setup authorization
ExponentialCMS.configure do |config|
  # Configure Bearer authorization: bearer
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ExponentialCMS::CommerceApi.new
item_id = 56 # Integer | 

begin
  # Takes an item off the wish list.
  result = api_instance.commerce_wishlist_remove(item_id)
  p result
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_wishlist_remove: #{e}"
end
```

#### Using the commerce_wishlist_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CommerceWishlist>, Integer, Hash)> commerce_wishlist_remove_with_http_info(item_id)

```ruby
begin
  # Takes an item off the wish list.
  data, status_code, headers = api_instance.commerce_wishlist_remove_with_http_info(item_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CommerceWishlist>
rescue ExponentialCMS::ApiError => e
  puts "Error when calling CommerceApi->commerce_wishlist_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **item_id** | **Integer** |  |  |

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json, application/problem+json

