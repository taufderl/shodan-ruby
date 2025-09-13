# ShodanApi::DirectoryMethodsApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**list_queries**](DirectoryMethodsApi.md#list_queries) | **GET** /shodan/query | List the saved search queries |
| [**list_query_tags**](DirectoryMethodsApi.md#list_query_tags) | **GET** /shodan/query/tags | List the most popular tags |
| [**search_queries**](DirectoryMethodsApi.md#search_queries) | **GET** /shodan/query/search | Search the directory of saved search queries |


## list_queries

> Object list_queries(key)

List the saved search queries

Use this method to obtain a list of search queries that users have saved in Shodan.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::DirectoryMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List the saved search queries
  result = api_instance.list_queries(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling DirectoryMethodsApi->list_queries: #{e}"
end
```

#### Using the list_queries_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_queries_with_http_info(key)

```ruby
begin
  # List the saved search queries
  data, status_code, headers = api_instance.list_queries_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling DirectoryMethodsApi->list_queries_with_http_info: #{e}"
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


## list_query_tags

> Object list_query_tags(key)

List the most popular tags

Use this method to obtain a list of popular tags for the saved search queries in Shodan.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::DirectoryMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List the most popular tags
  result = api_instance.list_query_tags(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling DirectoryMethodsApi->list_query_tags: #{e}"
end
```

#### Using the list_query_tags_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_query_tags_with_http_info(key)

```ruby
begin
  # List the most popular tags
  data, status_code, headers = api_instance.list_query_tags_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling DirectoryMethodsApi->list_query_tags_with_http_info: #{e}"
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


## search_queries

> Object search_queries(key, query)

Search the directory of saved search queries

Use this method to search the directory of search queries that users have saved in Shodan.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::DirectoryMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
query = 'webcam' # String | What to search for in the directory of saved search queries

begin
  # Search the directory of saved search queries
  result = api_instance.search_queries(key, query)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling DirectoryMethodsApi->search_queries: #{e}"
end
```

#### Using the search_queries_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> search_queries_with_http_info(key, query)

```ruby
begin
  # Search the directory of saved search queries
  data, status_code, headers = api_instance.search_queries_with_http_info(key, query)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling DirectoryMethodsApi->search_queries_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **query** | **String** | What to search for in the directory of saved search queries |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

