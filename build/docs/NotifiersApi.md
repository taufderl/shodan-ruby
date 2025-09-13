# ShodanApi::NotifiersApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_notifier**](NotifiersApi.md#create_notifier) | **POST** /notifier | Create a new notification service for the user |
| [**delete_notifier**](NotifiersApi.md#delete_notifier) | **DELETE** /notifier/{id} | Delete a notification service |
| [**edit_notifier**](NotifiersApi.md#edit_notifier) | **PUT** /notifier/{id} | Edit a notifier |
| [**get_notifier_info**](NotifiersApi.md#get_notifier_info) | **GET** /notifier/{id} | Get information about a notifier |
| [**list_notifiers**](NotifiersApi.md#list_notifiers) | **GET** /notifier | List all user-created notifiers |
| [**list_providers**](NotifiersApi.md#list_providers) | **GET** /notifier/provider | List of available notification providers |


## create_notifier

> create_notifier(key, opts)

Create a new notification service for the user

Use this method to create a new notification service endpoint that Shodan services can send notifications through.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NotifiersApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
opts = {
  provider: 'provider_example', # String | Provider name as returned by /notifier/provider
  description: 'description_example', # String | Description of the notifier
  to: 'to_example' # String | Arguments required by the provider
}

begin
  # Create a new notification service for the user
  api_instance.create_notifier(key, opts)
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->create_notifier: #{e}"
end
```

#### Using the create_notifier_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> create_notifier_with_http_info(key, opts)

```ruby
begin
  # Create a new notification service for the user
  data, status_code, headers = api_instance.create_notifier_with_http_info(key, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->create_notifier_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **provider** | **String** | Provider name as returned by /notifier/provider | [optional] |
| **description** | **String** | Description of the notifier | [optional] |
| **to** | **String** | Arguments required by the provider | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/x-www-form-urlencoded
- **Accept**: application/json


## delete_notifier

> delete_notifier(key, id)

Delete a notification service

Remove the notification service created for the user.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NotifiersApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'XEmmdaPJxE1kknJq' # String | Notifier ID

begin
  # Delete a notification service
  api_instance.delete_notifier(key, id)
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->delete_notifier: #{e}"
end
```

#### Using the delete_notifier_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> delete_notifier_with_http_info(key, id)

```ruby
begin
  # Delete a notification service
  data, status_code, headers = api_instance.delete_notifier_with_http_info(key, id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->delete_notifier_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Notifier ID |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## edit_notifier

> edit_notifier(key, id, opts)

Edit a notifier

Use this method to update the parameters of a notifier.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NotifiersApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'XEmmdaPJxE1kknJq' # String | Notifier ID
opts = {
  to: 'to_example' # String | Arguments required by the provider
}

begin
  # Edit a notifier
  api_instance.edit_notifier(key, id, opts)
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->edit_notifier: #{e}"
end
```

#### Using the edit_notifier_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> edit_notifier_with_http_info(key, id, opts)

```ruby
begin
  # Edit a notifier
  data, status_code, headers = api_instance.edit_notifier_with_http_info(key, id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->edit_notifier_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Notifier ID |  |
| **to** | **String** | Arguments required by the provider | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/x-www-form-urlencoded
- **Accept**: application/json


## get_notifier_info

> get_notifier_info(key, id)

Get information about a notifier

Use this method to create a new notification service endpoint that Shodan services can send notifications through.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NotifiersApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'kLlNZVxaBKRQkcsl' # String | Notifier ID

begin
  # Get information about a notifier
  api_instance.get_notifier_info(key, id)
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->get_notifier_info: #{e}"
end
```

#### Using the get_notifier_info_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> get_notifier_info_with_http_info(key, id)

```ruby
begin
  # Get information about a notifier
  data, status_code, headers = api_instance.get_notifier_info_with_http_info(key, id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->get_notifier_info_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Notifier ID |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_notifiers

> list_notifiers(key)

List all user-created notifiers

Get a list of all the notifiers that the user has created.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NotifiersApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List all user-created notifiers
  api_instance.list_notifiers(key)
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->list_notifiers: #{e}"
end
```

#### Using the list_notifiers_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> list_notifiers_with_http_info(key)

```ruby
begin
  # List all user-created notifiers
  data, status_code, headers = api_instance.list_notifiers_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->list_notifiers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_providers

> list_providers(key)

List of available notification providers

Get a list of all the notification providers that are available and the parameters to submit when creating them.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NotifiersApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List of available notification providers
  api_instance.list_providers(key)
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->list_providers: #{e}"
end
```

#### Using the list_providers_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> list_providers_with_http_info(key)

```ruby
begin
  # List of available notification providers
  data, status_code, headers = api_instance.list_providers_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NotifiersApi->list_providers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

