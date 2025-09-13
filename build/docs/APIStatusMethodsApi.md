# ShodanApi::APIStatusMethodsApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_api_info**](APIStatusMethodsApi.md#get_api_info) | **GET** /api-info | API Plan Information |


## get_api_info

> Object get_api_info(key)

API Plan Information

Returns information about the API plan belonging to the given API key.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::APIStatusMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # API Plan Information
  result = api_instance.get_api_info(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling APIStatusMethodsApi->get_api_info: #{e}"
end
```

#### Using the get_api_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_api_info_with_http_info(key)

```ruby
begin
  # API Plan Information
  data, status_code, headers = api_instance.get_api_info_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling APIStatusMethodsApi->get_api_info_with_http_info: #{e}"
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

