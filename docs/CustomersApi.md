# AddressProofs::CustomersApi

All URIs are relative to *https://addressproofs.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**close_customer**](CustomersApi.md#close_customer) | **POST** /customers/close | Record that a customer relationship ended |
| [**erase_customer**](CustomersApi.md#erase_customer) | **POST** /customers/erase | Erase a customer&#39;s records |
| [**reopen_customer**](CustomersApi.md#reopen_customer) | **POST** /customers/reopen | Undo a customer closure |
| [**restore_customer**](CustomersApi.md#restore_customer) | **POST** /customers/restore | Restore an erased customer&#39;s records |


## close_customer

> <CustomerClosure> close_customer(close_customer_request)

Record that a customer relationship ended

Starts the retention period for organizations whose rule counts from the end of the relationship.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::CustomersApi.new
close_customer_request = AddressProofs::CloseCustomerRequest.new({customer_ref: 'cust_8213'}) # CloseCustomerRequest | 

begin
  # Record that a customer relationship ended
  result = api_instance.close_customer(close_customer_request)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->close_customer: #{e}"
end
```

#### Using the close_customer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CustomerClosure>, Integer, Hash)> close_customer_with_http_info(close_customer_request)

```ruby
begin
  # Record that a customer relationship ended
  data, status_code, headers = api_instance.close_customer_with_http_info(close_customer_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CustomerClosure>
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->close_customer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **close_customer_request** | [**CloseCustomerRequest**](CloseCustomerRequest.md) |  |  |

### Return type

[**CustomerClosure**](CustomerClosure.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## erase_customer

> <CustomerErased> erase_customer(customer_ref_request)

Erase a customer's records

Hides every verification for the customer now and deletes them for good after `purged_after_days`; restore undoes it until then. Refused while the organization has a retention hold.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::CustomersApi.new
customer_ref_request = AddressProofs::CustomerRefRequest.new({customer_ref: 'cust_8213'}) # CustomerRefRequest | 

begin
  # Erase a customer's records
  result = api_instance.erase_customer(customer_ref_request)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->erase_customer: #{e}"
end
```

#### Using the erase_customer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CustomerErased>, Integer, Hash)> erase_customer_with_http_info(customer_ref_request)

```ruby
begin
  # Erase a customer's records
  data, status_code, headers = api_instance.erase_customer_with_http_info(customer_ref_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CustomerErased>
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->erase_customer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_ref_request** | [**CustomerRefRequest**](CustomerRefRequest.md) |  |  |

### Return type

[**CustomerErased**](CustomerErased.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## reopen_customer

> <CustomerReopened> reopen_customer(customer_ref_request)

Undo a customer closure

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::CustomersApi.new
customer_ref_request = AddressProofs::CustomerRefRequest.new({customer_ref: 'cust_8213'}) # CustomerRefRequest | 

begin
  # Undo a customer closure
  result = api_instance.reopen_customer(customer_ref_request)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->reopen_customer: #{e}"
end
```

#### Using the reopen_customer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CustomerReopened>, Integer, Hash)> reopen_customer_with_http_info(customer_ref_request)

```ruby
begin
  # Undo a customer closure
  data, status_code, headers = api_instance.reopen_customer_with_http_info(customer_ref_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CustomerReopened>
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->reopen_customer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_ref_request** | [**CustomerRefRequest**](CustomerRefRequest.md) |  |  |

### Return type

[**CustomerReopened**](CustomerReopened.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## restore_customer

> <CustomerRestored> restore_customer(customer_ref_request)

Restore an erased customer's records

Within the purge window after an erase.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::CustomersApi.new
customer_ref_request = AddressProofs::CustomerRefRequest.new({customer_ref: 'cust_8213'}) # CustomerRefRequest | 

begin
  # Restore an erased customer's records
  result = api_instance.restore_customer(customer_ref_request)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->restore_customer: #{e}"
end
```

#### Using the restore_customer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CustomerRestored>, Integer, Hash)> restore_customer_with_http_info(customer_ref_request)

```ruby
begin
  # Restore an erased customer's records
  data, status_code, headers = api_instance.restore_customer_with_http_info(customer_ref_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CustomerRestored>
rescue AddressProofs::ApiError => e
  puts "Error when calling CustomersApi->restore_customer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_ref_request** | [**CustomerRefRequest**](CustomerRefRequest.md) |  |  |

### Return type

[**CustomerRestored**](CustomerRestored.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

