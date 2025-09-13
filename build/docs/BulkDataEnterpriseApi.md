# ShodanApi::BulkDataEnterpriseApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**list_datasets**](BulkDataEnterpriseApi.md#list_datasets) | **GET** /shodan/data | Get a list of available datasets |
| [**list_files**](BulkDataEnterpriseApi.md#list_files) | **GET** /shodan/data/{dataset} | List the files for a dataset |


## list_datasets

> Object list_datasets(key)

Get a list of available datasets

Use this method to see a list of the datasets that are available for download.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::BulkDataEnterpriseApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # Get a list of available datasets
  result = api_instance.list_datasets(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling BulkDataEnterpriseApi->list_datasets: #{e}"
end
```

#### Using the list_datasets_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_datasets_with_http_info(key)

```ruby
begin
  # Get a list of available datasets
  data, status_code, headers = api_instance.list_datasets_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling BulkDataEnterpriseApi->list_datasets_with_http_info: #{e}"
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


## list_files

> Object list_files(key, dataset)

List the files for a dataset

Get a list of files that are available for download from the provided dataset.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::BulkDataEnterpriseApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
dataset = 'raw-daily' # String | Name of the dataset

begin
  # List the files for a dataset
  result = api_instance.list_files(key, dataset)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling BulkDataEnterpriseApi->list_files: #{e}"
end
```

#### Using the list_files_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_files_with_http_info(key, dataset)

```ruby
begin
  # List the files for a dataset
  data, status_code, headers = api_instance.list_files_with_http_info(key, dataset)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling BulkDataEnterpriseApi->list_files_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **dataset** | **String** | Name of the dataset |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

