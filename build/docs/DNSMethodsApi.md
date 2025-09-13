# ShodanApi::DNSMethodsApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_domain_info**](DNSMethodsApi.md#get_domain_info) | **GET** /dns/domain/{domain} | Domain Information |
| [**resolve_dns**](DNSMethodsApi.md#resolve_dns) | **GET** /dns/resolve | DNS Lookup |
| [**reverse_dns**](DNSMethodsApi.md#reverse_dns) | **GET** /dns/reverse | Reverse DNS Lookup |


## get_domain_info

> Object get_domain_info(key, domain)

Domain Information

Get all the subdomains and other DNS entries for the given domain. Uses 1 query credit per lookup.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::DNSMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
domain = 'google.com' # String | Domain name to lookup; example \"cnn.com\"

begin
  # Domain Information
  result = api_instance.get_domain_info(key, domain)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling DNSMethodsApi->get_domain_info: #{e}"
end
```

#### Using the get_domain_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_domain_info_with_http_info(key, domain)

```ruby
begin
  # Domain Information
  data, status_code, headers = api_instance.get_domain_info_with_http_info(key, domain)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling DNSMethodsApi->get_domain_info_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **domain** | **String** | Domain name to lookup; example \&quot;cnn.com\&quot; |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## resolve_dns

> Object resolve_dns(key, opts)

DNS Lookup

Look up the IP address for the provided list of hostnames.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::DNSMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
opts = {
  hostnames: 'google.com,facebook.com' # String | Comma-separated list of hostnames; example \"google.com,bing.com\"
}

begin
  # DNS Lookup
  result = api_instance.resolve_dns(key, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling DNSMethodsApi->resolve_dns: #{e}"
end
```

#### Using the resolve_dns_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> resolve_dns_with_http_info(key, opts)

```ruby
begin
  # DNS Lookup
  data, status_code, headers = api_instance.resolve_dns_with_http_info(key, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling DNSMethodsApi->resolve_dns_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **hostnames** | **String** | Comma-separated list of hostnames; example \&quot;google.com,bing.com\&quot; | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## reverse_dns

> Object reverse_dns(key, opts)

Reverse DNS Lookup

Look up the hostnames that have been defined for the given list of IP addresses.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::DNSMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
opts = {
  ips: 8.8.8.8,1.1.1.1 # Float | Comma-separated list of IP addresses; example \"74.125.227.230,204.79.197.200\"
}

begin
  # Reverse DNS Lookup
  result = api_instance.reverse_dns(key, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling DNSMethodsApi->reverse_dns: #{e}"
end
```

#### Using the reverse_dns_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> reverse_dns_with_http_info(key, opts)

```ruby
begin
  # Reverse DNS Lookup
  data, status_code, headers = api_instance.reverse_dns_with_http_info(key, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling DNSMethodsApi->reverse_dns_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **ips** | **Float** | Comma-separated list of IP addresses; example \&quot;74.125.227.230,204.79.197.200\&quot; | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

