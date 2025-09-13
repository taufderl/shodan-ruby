# ShodanApi::AccountMethodsApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_profile**](AccountMethodsApi.md#get_profile) | **GET** /account/profile | Account Methods |


## get_profile

> Object get_profile(key)

Account Methods

Returns information about the Shodan account linked to this API key.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::AccountMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # Account Methods
  result = api_instance.get_profile(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling AccountMethodsApi->get_profile: #{e}"
end
```

#### Using the get_profile_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_profile_with_http_info(key)

```ruby
begin
  # Account Methods
  data, status_code, headers = api_instance.get_profile_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling AccountMethodsApi->get_profile_with_http_info: #{e}"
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

