# ShodanApi::NetworkAlertsApi

All URIs are relative to *https://api.shodan.io*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**add_notifier**](NetworkAlertsApi.md#add_notifier) | **PUT** /shodan/alert/{id}/notifier/{notifier_id} | Add the notifier to the alert |
| [**add_to_whitelist**](NetworkAlertsApi.md#add_to_whitelist) | **PUT** /shodan/alert/{id}/trigger/{trigger}/ignore/{service} | Add to Whitelist |
| [**create_alert**](NetworkAlertsApi.md#create_alert) | **POST** /shodan/alert | Create an alert to monitor a network range |
| [**delete_alert**](NetworkAlertsApi.md#delete_alert) | **DELETE** /shodan/alert/{id} | Delete an alert |
| [**disable_trigger**](NetworkAlertsApi.md#disable_trigger) | **DELETE** /shodan/alert/{id}/trigger/{trigger} | Disable a trigger |
| [**edit_alert**](NetworkAlertsApi.md#edit_alert) | **POST** /shodan/alert/{id} | Edit the networks monitored in an alert |
| [**enable_trigger**](NetworkAlertsApi.md#enable_trigger) | **PUT** /shodan/alert/{id}/trigger/{trigger} | Enable a trigger |
| [**get_alert_info**](NetworkAlertsApi.md#get_alert_info) | **GET** /shodan/alert/{id}/info | Get the details for a network alert |
| [**get_alerts_info**](NetworkAlertsApi.md#get_alerts_info) | **GET** /shodan/alert/info | Get a list of all the created alerts |
| [**list_triggers**](NetworkAlertsApi.md#list_triggers) | **GET** /shodan/alert/triggers | Get a list of available triggers |
| [**remove_from_whitelist**](NetworkAlertsApi.md#remove_from_whitelist) | **DELETE** /shodan/alert/{id}/trigger/{trigger}/ignore/{service} | Remove from Whitelist |
| [**remove_notifier**](NetworkAlertsApi.md#remove_notifier) | **DELETE** /shodan/alert/{id}/notifier/{notifier_id} | Remove the notifier from the alert |


## add_notifier

> add_notifier(key, id, notifier_id)

Add the notifier to the alert

Add the specified notifier to the network alert. Notifications are only sent if triggers have also been enabled. For each created user, there is a **default** notifier which will sent via email.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'G20GRU32X1R6AYTB' # String | Alert ID
notifier_id = 'notifier_id_example' # String | Notifier ID

begin
  # Add the notifier to the alert
  api_instance.add_notifier(key, id, notifier_id)
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->add_notifier: #{e}"
end
```

#### Using the add_notifier_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> add_notifier_with_http_info(key, id, notifier_id)

```ruby
begin
  # Add the notifier to the alert
  data, status_code, headers = api_instance.add_notifier_with_http_info(key, id, notifier_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->add_notifier_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |
| **notifier_id** | **String** | Notifier ID |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## add_to_whitelist

> add_to_whitelist(key, id, trigger, service)

Add to Whitelist

Ignore the specified service when it is matched for the trigger.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = '0DC55K0N2HHZS3D1' # String | Alert ID
trigger = 'open_database,iot' # String | Comma-separated list of trigger names
service = 1.1.1.1:53 # Float | Service specified in the format \"ip:port\" (ex. \"1.1.1.1:80\")

begin
  # Add to Whitelist
  api_instance.add_to_whitelist(key, id, trigger, service)
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->add_to_whitelist: #{e}"
end
```

#### Using the add_to_whitelist_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> add_to_whitelist_with_http_info(key, id, trigger, service)

```ruby
begin
  # Add to Whitelist
  data, status_code, headers = api_instance.add_to_whitelist_with_http_info(key, id, trigger, service)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->add_to_whitelist_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |
| **trigger** | **String** | Comma-separated list of trigger names |  |
| **service** | **Float** | Service specified in the format \&quot;ip:port\&quot; (ex. \&quot;1.1.1.1:80\&quot;) |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_alert

> Object create_alert(key, opts)

Create an alert to monitor a network range

Use this method to create a network alert for a defined IP/ netblock which can be used to subscribe to changes/ events that are discovered within that range.  ## **Parameters**  The alert is created by sending a JSON encoded object that has the structure:  ``` json {     \"name\": {name},     \"filters\": {         \"ip\": {ip},     },     \"expires\": {expires}, } ```  - **name:** \\[String\\] The name to describe the network alert. - **filters:** \\[Object\\] An object specifying the criteria that an alert should trigger. The only supported option at the moment is the \"ip\" filter. - **filters.ip:** \\[String\\] A list of IPs or network ranges defined using CIDR notation. - **expires (optional):** \\[Integer\\] Number of seconds that the alert should be active.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
opts = {
  body: { ... } # Object | 
}

begin
  # Create an alert to monitor a network range
  result = api_instance.create_alert(key, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->create_alert: #{e}"
end
```

#### Using the create_alert_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> create_alert_with_http_info(key, opts)

```ruby
begin
  # Create an alert to monitor a network range
  data, status_code, headers = api_instance.create_alert_with_http_info(key, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->create_alert_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **body** | **Object** |  | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## delete_alert

> Object delete_alert(key, id)

Delete an alert

Remove the specified network alert.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'AIW105ULY10RKIHX' # String | Alert ID

begin
  # Delete an alert
  result = api_instance.delete_alert(key, id)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->delete_alert: #{e}"
end
```

#### Using the delete_alert_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> delete_alert_with_http_info(key, id)

```ruby
begin
  # Delete an alert
  data, status_code, headers = api_instance.delete_alert_with_http_info(key, id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->delete_alert_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## disable_trigger

> Object disable_trigger(key, id, trigger)

Disable a trigger

Stop getting notifications for the specified trigger.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = '0DC55K0N2HHZS3D1' # String | Alert ID
trigger = 'open_database,iot' # String | Comma-separated list of trigger names

begin
  # Disable a trigger
  result = api_instance.disable_trigger(key, id, trigger)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->disable_trigger: #{e}"
end
```

#### Using the disable_trigger_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> disable_trigger_with_http_info(key, id, trigger)

```ruby
begin
  # Disable a trigger
  data, status_code, headers = api_instance.disable_trigger_with_http_info(key, id, trigger)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->disable_trigger_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |
| **trigger** | **String** | Comma-separated list of trigger names |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## edit_alert

> Object edit_alert(key, id, opts)

Edit the networks monitored in an alert

Use this method to edit a network alert with a new list of IPs/ networks to keep track of.  ## **Parameters**  The alert is edited by sending a JSON encoded object that has the structure:  ``` json {     \"filters\": {         \"ip\": {ip},     }, } ```  - **filters:** \\[Object\\] An object specifying the criteria that an alert should trigger. The only supported option at the moment is the \"ip\" filter. - **filters.ip:** \\[String\\] A list of IPs or network ranges defined using CIDR notation.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | 
id = '0DC55K0N2HHZS3D1' # String | 
opts = {
  body: { ... } # Object | 
}

begin
  # Edit the networks monitored in an alert
  result = api_instance.edit_alert(key, id, opts)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->edit_alert: #{e}"
end
```

#### Using the edit_alert_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> edit_alert_with_http_info(key, id, opts)

```ruby
begin
  # Edit the networks monitored in an alert
  data, status_code, headers = api_instance.edit_alert_with_http_info(key, id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->edit_alert_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** |  |  |
| **id** | **String** |  |  |
| **body** | **Object** |  | [optional] |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## enable_trigger

> Object enable_trigger(key, id, trigger)

Enable a trigger

Get notifications when the specified trigger is met.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = '0DC55K0N2HHZS3D1' # String | Alert ID
trigger = 'open_database,iot' # String | Comma-separated list of trigger names

begin
  # Enable a trigger
  result = api_instance.enable_trigger(key, id, trigger)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->enable_trigger: #{e}"
end
```

#### Using the enable_trigger_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> enable_trigger_with_http_info(key, id, trigger)

```ruby
begin
  # Enable a trigger
  data, status_code, headers = api_instance.enable_trigger_with_http_info(key, id, trigger)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->enable_trigger_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |
| **trigger** | **String** | Comma-separated list of trigger names |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_alert_info

> Object get_alert_info(key, id)

Get the details for a network alert

Returns the information about a specific network alert.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = '0DC55K0N2HHZS3D1' # String | Alert ID

begin
  # Get the details for a network alert
  result = api_instance.get_alert_info(key, id)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->get_alert_info: #{e}"
end
```

#### Using the get_alert_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_alert_info_with_http_info(key, id)

```ruby
begin
  # Get the details for a network alert
  data, status_code, headers = api_instance.get_alert_info_with_http_info(key, id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->get_alert_info_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |

### Return type

**Object**

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_alerts_info

> Object get_alerts_info(key)

Get a list of all the created alerts

Returns a listing of all the network alerts that are currently active on the account.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # Get a list of all the created alerts
  result = api_instance.get_alerts_info(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->get_alerts_info: #{e}"
end
```

#### Using the get_alerts_info_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> get_alerts_info_with_http_info(key)

```ruby
begin
  # Get a list of all the created alerts
  data, status_code, headers = api_instance.get_alerts_info_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->get_alerts_info_with_http_info: #{e}"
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


## list_triggers

> Object list_triggers(key)

Get a list of available triggers

Returns a list of all the triggers that can be enabled on network alerts.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.

begin
  # Get a list of available triggers
  result = api_instance.list_triggers(key)
  p result
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->list_triggers: #{e}"
end
```

#### Using the list_triggers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> list_triggers_with_http_info(key)

```ruby
begin
  # Get a list of available triggers
  data, status_code, headers = api_instance.list_triggers_with_http_info(key)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->list_triggers_with_http_info: #{e}"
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


## remove_from_whitelist

> remove_from_whitelist(key, id, trigger, service)

Remove from Whitelist

Start getting notifications again for the specified trigger.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'G20GRU32X1R6AYTB' # String | Alert ID
trigger = 'open_database,iot' # String | Comma-separated list of trigger names
service = 1.1.1.1:53 # Float | Service specified in the format \"ip:port\" (ex. \"1.1.1.1:80\")

begin
  # Remove from Whitelist
  api_instance.remove_from_whitelist(key, id, trigger, service)
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->remove_from_whitelist: #{e}"
end
```

#### Using the remove_from_whitelist_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> remove_from_whitelist_with_http_info(key, id, trigger, service)

```ruby
begin
  # Remove from Whitelist
  data, status_code, headers = api_instance.remove_from_whitelist_with_http_info(key, id, trigger, service)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->remove_from_whitelist_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |
| **trigger** | **String** | Comma-separated list of trigger names |  |
| **service** | **Float** | Service specified in the format \&quot;ip:port\&quot; (ex. \&quot;1.1.1.1:80\&quot;) |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## remove_notifier

> remove_notifier(key, id, notifier_id)

Remove the notifier from the alert

Remove the notification service from the alert. Notifications are only sent if triggers have also been enabled.

### Examples

```ruby
require 'time'
require 'shodan'

api_instance = ShodanApi::NetworkAlertsApi.new
key = 'YOUR_API_KEY' # String | To use the API you need to have an API key, which you can get for free by creating a Shodan account.
id = 'G20GRU32X1R6AYTB' # String | Alert ID
notifier_id = 'notifier_id_example' # String | Notifier ID

begin
  # Remove the notifier from the alert
  api_instance.remove_notifier(key, id, notifier_id)
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->remove_notifier: #{e}"
end
```

#### Using the remove_notifier_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> remove_notifier_with_http_info(key, id, notifier_id)

```ruby
begin
  # Remove the notifier from the alert
  data, status_code, headers = api_instance.remove_notifier_with_http_info(key, id, notifier_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue ShodanApi::ApiError => e
  puts "Error when calling NetworkAlertsApi->remove_notifier_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | To use the API you need to have an API key, which you can get for free by creating a Shodan account. |  |
| **id** | **String** | Alert ID |  |
| **notifier_id** | **String** | Notifier ID |  |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

