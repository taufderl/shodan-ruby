# ShodanApi::UtilityMethodsApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_http_headers**](UtilityMethodsApi.md#get_http_headers) | **GET** /tools/httpheaders | HTTP Headers |
| [**get_my_ip**](UtilityMethodsApi.md#get_my_ip) | **GET** /tools/myip | My IP Address |


## get_http_headers

> get_http_headers(key)

HTTP Headers

Shows the HTTP headers that your client sends when connecting to a webserver.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::UtilityMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # HTTP Headers
  api_instance.get_http_headers(key)
rescue ShodanApi::ApiError => e
  puts "Error when calling UtilityMethodsApi->get_http_headers: #{e}"
end
```

#### Using the get_http_headers_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> get_http_headers_with_http_info(key)

```ruby
begin
  # HTTP Headers
  data, status_code, headers = api_instance.get_http_headers_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling UtilityMethodsApi->get_http_headers_with_http_info: #{e}"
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


## get_my_ip

> Object get_my_ip(key)

My IP Address

Get your current IP address as seen from the Internet.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::UtilityMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # My IP Address
  result = api_instance.get_my_ip(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling UtilityMethodsApi->get_my_ip: #{e}"
end
```

#### Using the get_my_ip_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_my_ip_with_http_info(key)

```ruby
begin
  # My IP Address
  data, status_code, headers = api_instance.get_my_ip_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling UtilityMethodsApi->get_my_ip_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

