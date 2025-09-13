# ShodanApi::OnDemandScanningApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**get_scan_status**](OnDemandScanningApi.md#get_scan_status) | **GET** /shodan/scans/{id} | Get the status of a scan request |
| [**list_all_ports**](OnDemandScanningApi.md#list_all_ports) | **GET** /shodan/ports | List all ports that Shodan is crawling on the Internet. |
| [**list_all_protocols**](OnDemandScanningApi.md#list_all_protocols) | **GET** /shodan/protocols | List all protocols that can be used when performing on-demand Internet scans via Shodan |
| [**list_scans**](OnDemandScanningApi.md#list_scans) | **GET** /shodan/scans | Get list of all the created scans |
| [**request_scan**](OnDemandScanningApi.md#request_scan) | **POST** /shodan/scan | Request Shodan to crawl an IP/ netblock |
| [**scan_internet**](OnDemandScanningApi.md#scan_internet) | **POST** /shodan/scan/internet | Crawl the Internet for a specific port and protocol using Shodan |


## get_scan_status

> Object get_scan_status(key, id)

Get the status of a scan request

Check the progress of a previously submitted scan request. Possible values for the status are:  - SUBMITTING - QUEUE - PROCESSING - DONE

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::OnDemandScanningApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'DQdcm6QYgENbGj0R' # String | The unique scan ID that was returned by /shodan/scan.

begin
  # Get the status of a scan request
  result = api_instance.get_scan_status(key, id)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->get_scan_status: #{e}"
end
```

#### Using the get_scan_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_scan_status_with_http_info(key, id)

```ruby
begin
  # Get the status of a scan request
  data, status_code, headers = api_instance.get_scan_status_with_http_info(key, id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->get_scan_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | The unique scan ID that was returned by /shodan/scan. |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_all_ports

> Object list_all_ports(key)

List all ports that Shodan is crawling on the Internet.

This method returns a list of port numbers that the crawlers are looking for.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::OnDemandScanningApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List all ports that Shodan is crawling on the Internet.
  result = api_instance.list_all_ports(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->list_all_ports: #{e}"
end
```

#### Using the list_all_ports_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_all_ports_with_http_info(key)

```ruby
begin
  # List all ports that Shodan is crawling on the Internet.
  data, status_code, headers = api_instance.list_all_ports_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->list_all_ports_with_http_info: #{e}"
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


## list_all_protocols

> Object list_all_protocols(key)

List all protocols that can be used when performing on-demand Internet scans via Shodan

This method returns an object containing all the protocols that can be used when launching an Internet scan.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::OnDemandScanningApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List all protocols that can be used when performing on-demand Internet scans via Shodan
  result = api_instance.list_all_protocols(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->list_all_protocols: #{e}"
end
```

#### Using the list_all_protocols_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_all_protocols_with_http_info(key)

```ruby
begin
  # List all protocols that can be used when performing on-demand Internet scans via Shodan
  data, status_code, headers = api_instance.list_all_protocols_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->list_all_protocols_with_http_info: #{e}"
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


## list_scans

> Object list_scans(key)

Get list of all the created scans

Returns a listing of all the on-demand scans that are currently active on the account.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::OnDemandScanningApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # Get list of all the created scans
  result = api_instance.list_scans(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->list_scans: #{e}"
end
```

#### Using the list_scans_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_scans_with_http_info(key)

```ruby
begin
  # Get list of all the created scans
  data, status_code, headers = api_instance.list_scans_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->list_scans_with_http_info: #{e}"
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


## request_scan

> Object request_scan(key, opts)

Request Shodan to crawl an IP/ netblock

Use this method to request Shodan to crawl a network.  ## **Requirements**  This method uses API scan credits: 1 IP consumes 1 scan credit. You must have a paid API plan (either one-time payment or subscription) in order to use this method.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::OnDemandScanningApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
opts = {
  ips: 8.14 # Float | - A comma-separated list of IPs or netblocks (in CIDR notation) that should get crawled. - A list of services that should get scanned, where a service is defined as a [port, protocol].
}

begin
  # Request Shodan to crawl an IP/ netblock
  result = api_instance.request_scan(key, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->request_scan: #{e}"
end
```

#### Using the request_scan_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> request_scan_with_http_info(key, opts)

```ruby
begin
  # Request Shodan to crawl an IP/ netblock
  data, status_code, headers = api_instance.request_scan_with_http_info(key, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->request_scan_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **ips** | **Float** | - A comma-separated list of IPs or netblocks (in CIDR notation) that should get crawled. - A list of services that should get scanned, where a service is defined as a [port, protocol]. | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/x-www-form-urlencoded
- **Accept**: application/json


## scan_internet

> Object scan_internet(key, opts)

Crawl the Internet for a specific port and protocol using Shodan

Use this method to request Shodan to crawl the Internet for a specific port.  ## **Requirements**  This method is restricted to security researchers and companies with a Shodan Enterprise Data license. To apply for access to this method as a researcher, please email [jmath@shodan.io](mailto:jmath@shodan.io) with information about your project. Access is restricted to prevent abuse.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::OnDemandScanningApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
opts = {
  port: 56, # Integer | The port that Shodan should crawl the Internet for
  protocol: 'protocol_example' # String | he name of the protocol that should be used to interrogate the port. See /shodan/protocols for a list of supported protocols
}

begin
  # Crawl the Internet for a specific port and protocol using Shodan
  result = api_instance.scan_internet(key, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->scan_internet: #{e}"
end
```

#### Using the scan_internet_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> scan_internet_with_http_info(key, opts)

```ruby
begin
  # Crawl the Internet for a specific port and protocol using Shodan
  data, status_code, headers = api_instance.scan_internet_with_http_info(key, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling OnDemandScanningApi->scan_internet_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **port** | **Integer** | The port that Shodan should crawl the Internet for | [optional] |
| **protocol** | **String** | he name of the protocol that should be used to interrogate the port. See /shodan/protocols for a list of supported protocols | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/x-www-form-urlencoded
- **Accept**: application/json

