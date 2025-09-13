# ShodanApi::ManageOrganizationEnterpriseApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_member**](ManageOrganizationEnterpriseApi.md#add_member) | **PUT** /org/member/{user} | Add a new member |
| [**get_organization**](ManageOrganizationEnterpriseApi.md#get_organization) | **GET** /org | General Information |
| [**remove_member**](ManageOrganizationEnterpriseApi.md#remove_member) | **DELETE** /org/member/{user} | Remove a member |


## add_member

> add_member(key, user, opts)

Add a new member

Add a Shodan user to the organization and upgrade them.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::ManageOrganizationEnterpriseApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
user = 'new-member@shodan.io' # String | Username or email of the Shodan user
opts = {
  notify: false # Boolean | Whether or not to send an email notification
}

begin
  # Add a new member
  api_instance.add_member(key, user, opts)
rescue ShodanApi::ApiError => e
  puts "Error when calling ManageOrganizationEnterpriseApi->add_member: #{e}"
end
```

#### Using the add_member_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> add_member_with_http_info(key, user, opts)

```ruby
begin
  # Add a new member
  data, status_code, headers = api_instance.add_member_with_http_info(key, user, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling ManageOrganizationEnterpriseApi->add_member_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **user** | **String** | Username or email of the Shodan user |  |
| **notify** | **Boolean** | Whether or not to send an email notification | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_organization

> get_organization(key)

General Information

Get information about your organization such as the list of its members, upgrades, authorized domains and more.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::ManageOrganizationEnterpriseApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # General Information
  api_instance.get_organization(key)
rescue ShodanApi::ApiError => e
  puts "Error when calling ManageOrganizationEnterpriseApi->get_organization: #{e}"
end
```

#### Using the get_organization_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> get_organization_with_http_info(key)

```ruby
begin
  # General Information
  data, status_code, headers = api_instance.get_organization_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling ManageOrganizationEnterpriseApi->get_organization_with_http_info: #{e}"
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


## remove_member

> remove_member(key, user)

Remove a member

Remove and downgrade the provided member from the organization.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::ManageOrganizationEnterpriseApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
user = 'new-member@shodan.io' # String | Username or email of the Shodan user

begin
  # Remove a member
  api_instance.remove_member(key, user)
rescue ShodanApi::ApiError => e
  puts "Error when calling ManageOrganizationEnterpriseApi->remove_member: #{e}"
end
```

#### Using the remove_member_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> remove_member_with_http_info(key, user)

```ruby
begin
  # Remove a member
  data, status_code, headers = api_instance.remove_member_with_http_info(key, user)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling ManageOrganizationEnterpriseApi->remove_member_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **user** | **String** | Username or email of the Shodan user |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

