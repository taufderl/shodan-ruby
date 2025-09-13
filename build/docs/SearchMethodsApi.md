# ShodanApi::SearchMethodsApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**host_information**](SearchMethodsApi.md#host_information) | **GET** /shodan/host/{ip} | Host Information |
| [**list_search_facets**](SearchMethodsApi.md#list_search_facets) | **GET** /shodan/host/search/facets | List all search facets |
| [**list_search_filters**](SearchMethodsApi.md#list_search_filters) | **GET** /shodan/host/search/filters | List all filters that can be used when searching |
| [**list_search_tokens**](SearchMethodsApi.md#list_search_tokens) | **GET** /shodan/host/search/tokens | Break the search query into tokens |
| [**search_host**](SearchMethodsApi.md#search_host) | **GET** /shodan/host/search | Search Shodan |
| [**search_host_count**](SearchMethodsApi.md#search_host_count) | **GET** /shodan/host/count | Search Shodan without Results |


## host_information

> Object host_information(key, ip, opts)

Host Information

Returns all services that have been found on the given host IP.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::SearchMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
ip = '8.8.8.8' # String | Host IP address
opts = {
  history: false, # Boolean | True if all historical banners should be returned (default: False).
  minify: false # Boolean | True to only return the list of ports and the general host information, no banners. (default: False).
}

begin
  # Host Information
  result = api_instance.host_information(key, ip, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->host_information: #{e}"
end
```

#### Using the host_information_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> host_information_with_http_info(key, ip, opts)

```ruby
begin
  # Host Information
  data, status_code, headers = api_instance.host_information_with_http_info(key, ip, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->host_information_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **ip** | **String** | Host IP address |  |
| **history** | **Boolean** | True if all historical banners should be returned (default: False). | [optional] |
| **minify** | **Boolean** | True to only return the list of ports and the general host information, no banners. (default: False). | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_search_facets

> Object list_search_facets(key)

List all search facets

This method returns a list of facets that can be used to get a breakdown of the top values for a property.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::SearchMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List all search facets
  result = api_instance.list_search_facets(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->list_search_facets: #{e}"
end
```

#### Using the list_search_facets_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_search_facets_with_http_info(key)

```ruby
begin
  # List all search facets
  data, status_code, headers = api_instance.list_search_facets_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->list_search_facets_with_http_info: #{e}"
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


## list_search_filters

> Object list_search_filters(key)

List all filters that can be used when searching

This method returns a list of search filters that can be used in the search query.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::SearchMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # List all filters that can be used when searching
  result = api_instance.list_search_filters(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->list_search_filters: #{e}"
end
```

#### Using the list_search_filters_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_search_filters_with_http_info(key)

```ruby
begin
  # List all filters that can be used when searching
  data, status_code, headers = api_instance.list_search_filters_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->list_search_filters_with_http_info: #{e}"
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


## list_search_tokens

> Object list_search_tokens(key, query)

Break the search query into tokens

This method lets you determine which filters are being used by the query string and what parameters were provided to the filters.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::SearchMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
query = 'Raspbian port:22' # String | Shodan search query. The provided string is used to search the database of banners in Shodan, with the additional option to provide filters inside the search query using a \"filter:value\" format. For example, the following search query would find Apache Web servers located in Germany: \"apache country:DE\".

begin
  # Break the search query into tokens
  result = api_instance.list_search_tokens(key, query)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->list_search_tokens: #{e}"
end
```

#### Using the list_search_tokens_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_search_tokens_with_http_info(key, query)

```ruby
begin
  # Break the search query into tokens
  data, status_code, headers = api_instance.list_search_tokens_with_http_info(key, query)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->list_search_tokens_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **query** | **String** | Shodan search query. The provided string is used to search the database of banners in Shodan, with the additional option to provide filters inside the search query using a \&quot;filter:value\&quot; format. For example, the following search query would find Apache Web servers located in Germany: \&quot;apache country:DE\&quot;. |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## search_host

> Object search_host(key, query, opts)

Search Shodan

Search Shodan using the same query syntax as the website and use facets to get summary information for different properties.  ## **Requirements**  This method may use API query credits depending on usage. If any of the following criteria are met, your account will be deducted 1 query credit:  1. The search query contains a filter. 2. Accessing results past the 1st page using the \"page\". For every 100 results past the 1st page 1 query credit is deducted.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::SearchMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
query = 'port:22' # String | Shodan search query. The provided string is used to search the database of banners in Shodan, with the additional option to provide filters inside the search query using a \"filter:value\" format. For example, the following search query would find Apache Web servers located in Germany: \"apache country:DE\".
opts = {
  facets: 'org,os', # String | A comma-separated list of properties to get summary information on. Property names can also be in the format of \"property:count\", where \"count\" is the number of facets that will be returned for a property (i.e. \"country:100\" to get the top 100 countries for a search query). Visit the Shodan website's Facet Analysis page for an up-to-date list of available facets:
  page: 1 # Integer | The page number to page through results 100 at a time (default: 1)
}

begin
  # Search Shodan
  result = api_instance.search_host(key, query, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->search_host: #{e}"
end
```

#### Using the search_host_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> search_host_with_http_info(key, query, opts)

```ruby
begin
  # Search Shodan
  data, status_code, headers = api_instance.search_host_with_http_info(key, query, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->search_host_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **query** | **String** | Shodan search query. The provided string is used to search the database of banners in Shodan, with the additional option to provide filters inside the search query using a \&quot;filter:value\&quot; format. For example, the following search query would find Apache Web servers located in Germany: \&quot;apache country:DE\&quot;. |  |
| **facets** | **String** | A comma-separated list of properties to get summary information on. Property names can also be in the format of \&quot;property:count\&quot;, where \&quot;count\&quot; is the number of facets that will be returned for a property (i.e. \&quot;country:100\&quot; to get the top 100 countries for a search query). Visit the Shodan website&#39;s Facet Analysis page for an up-to-date list of available facets: | [optional] |
| **page** | **Integer** | The page number to page through results 100 at a time (default: 1) | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## search_host_count

> Object search_host_count(key, query, opts)

Search Shodan without Results

This method behaves identical to \"/shodan/host/search\" with the only difference that this method does not return any host results, it only returns the total number of results that matched the query and any facet information that was requested. As a result this method does not consume query credits.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::SearchMethodsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
query = 'port:22' # String | Shodan search query. The provided string is used to search the database of banners in Shodan, with the additional option to provide filters inside the search query using a \"filter:value\" format. For example, the following search query would find Apache Web servers located in Germany: \"apache country:DE\". [List of Filters](https://www.shodan.io/search/filters)
opts = {
  facets: 'org,os' # String | A comma-separated list of properties to get summary information on. Property names can also be in the format of \"property:count\", where \"count\" is the number of facets that will be returned for a property (i.e. \"country:100\" to get the top 100 countries for a search query). Visit the Shodan website's Facet Analysis page for an up-to-date list of available facets: [Explore Facets](https://beta.shodan.io/search/facet)
}

begin
  # Search Shodan without Results
  result = api_instance.search_host_count(key, query, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->search_host_count: #{e}"
end
```

#### Using the search_host_count_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> search_host_count_with_http_info(key, query, opts)

```ruby
begin
  # Search Shodan without Results
  data, status_code, headers = api_instance.search_host_count_with_http_info(key, query, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling SearchMethodsApi->search_host_count_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **query** | **String** | Shodan search query. The provided string is used to search the database of banners in Shodan, with the additional option to provide filters inside the search query using a \&quot;filter:value\&quot; format. For example, the following search query would find Apache Web servers located in Germany: \&quot;apache country:DE\&quot;. [List of Filters](https://www.shodan.io/search/filters) |  |
| **facets** | **String** | A comma-separated list of properties to get summary information on. Property names can also be in the format of \&quot;property:count\&quot;, where \&quot;count\&quot; is the number of facets that will be returned for a property (i.e. \&quot;country:100\&quot; to get the top 100 countries for a search query). Visit the Shodan website&#39;s Facet Analysis page for an up-to-date list of available facets: [Explore Facets](https://beta.shodan.io/search/facet) | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

