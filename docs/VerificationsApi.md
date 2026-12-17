# AddressProofs::VerificationsApi

All URIs are relative to *https://addressproofs.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**cancel_verification**](VerificationsApi.md#cancel_verification) | **POST** /verifications/{id}/cancel | Cancel a pending verification |
| [**check_verification_coverage**](VerificationsApi.md#check_verification_coverage) | **GET** /verifications/{id}/covers | Check whether a verified proof covers an address |
| [**create_verification**](VerificationsApi.md#create_verification) | **POST** /verifications | Create a verification |
| [**get_verification**](VerificationsApi.md#get_verification) | **GET** /verifications/{id} | Get a verification |
| [**get_verification_evidence**](VerificationsApi.md#get_verification_evidence) | **GET** /verifications/{id}/evidence | Get the signed evidence bundle |
| [**get_verification_screenshot**](VerificationsApi.md#get_verification_screenshot) | **GET** /verifications/{id}/screenshot | Download the customer&#39;s screenshot |
| [**list_verifications**](VerificationsApi.md#list_verifications) | **GET** /verifications | List verifications |
| [**review_verification**](VerificationsApi.md#review_verification) | **POST** /verifications/{id}/review | Approve or reject a verification that needs review |


## cancel_verification

> <Verification> cancel_verification(id)

Cancel a pending verification

The link stops working. Only pending verifications can be canceled.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
id = 'ver_3kQ9mT2xLp8VwR4nYc6b' # String | The verification id (ver_…).

begin
  # Cancel a pending verification
  result = api_instance.cancel_verification(id)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->cancel_verification: #{e}"
end
```

#### Using the cancel_verification_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Verification>, Integer, Hash)> cancel_verification_with_http_info(id)

```ruby
begin
  # Cancel a pending verification
  data, status_code, headers = api_instance.cancel_verification_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Verification>
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->cancel_verification_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The verification id (ver_…). |  |

### Return type

[**Verification**](Verification.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## check_verification_coverage

> <Coverage> check_verification_coverage(id, address, opts)

Check whether a verified proof covers an address

A whole-wallet (xpub) proof covers every receive and change address of the account up to `max_index`. Any other proof covers only its own address.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
id = 'ver_3kQ9mT2xLp8VwR4nYc6b' # String | The verification id (ver_…).
address = 'address_example' # String | 
opts = {
  max_index: 56 # Integer | 
}

begin
  # Check whether a verified proof covers an address
  result = api_instance.check_verification_coverage(id, address, opts)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->check_verification_coverage: #{e}"
end
```

#### Using the check_verification_coverage_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Coverage>, Integer, Hash)> check_verification_coverage_with_http_info(id, address, opts)

```ruby
begin
  # Check whether a verified proof covers an address
  data, status_code, headers = api_instance.check_verification_coverage_with_http_info(id, address, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Coverage>
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->check_verification_coverage_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The verification id (ver_…). |  |
| **address** | **String** |  |  |
| **max_index** | **Integer** |  | [optional][default to 1000] |

### Return type

[**Coverage**](Coverage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## create_verification

> <Verification> create_verification(create_verification_request)

Create a verification

Creates a single-use signing link for one customer. Uses one credit on trial plans.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
create_verification_request = AddressProofs::CreateVerificationRequest.new({customer_ref: 'cust_8213'}) # CreateVerificationRequest | 

begin
  # Create a verification
  result = api_instance.create_verification(create_verification_request)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->create_verification: #{e}"
end
```

#### Using the create_verification_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Verification>, Integer, Hash)> create_verification_with_http_info(create_verification_request)

```ruby
begin
  # Create a verification
  data, status_code, headers = api_instance.create_verification_with_http_info(create_verification_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Verification>
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->create_verification_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_verification_request** | [**CreateVerificationRequest**](CreateVerificationRequest.md) |  |  |

### Return type

[**Verification**](Verification.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## get_verification

> <Verification> get_verification(id)

Get a verification

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
id = 'ver_3kQ9mT2xLp8VwR4nYc6b' # String | The verification id (ver_…).

begin
  # Get a verification
  result = api_instance.get_verification(id)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->get_verification: #{e}"
end
```

#### Using the get_verification_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Verification>, Integer, Hash)> get_verification_with_http_info(id)

```ruby
begin
  # Get a verification
  data, status_code, headers = api_instance.get_verification_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Verification>
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->get_verification_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The verification id (ver_…). |  |

### Return type

[**Verification**](Verification.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_verification_evidence

> <EvidenceBundle> get_verification_evidence(id)

Get the signed evidence bundle

A JSON record of the check, signed with Ed25519. Verify it against the keys at `/.well-known/jwks.json` (see the evidence docs).

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
id = 'ver_3kQ9mT2xLp8VwR4nYc6b' # String | The verification id (ver_…).

begin
  # Get the signed evidence bundle
  result = api_instance.get_verification_evidence(id)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->get_verification_evidence: #{e}"
end
```

#### Using the get_verification_evidence_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EvidenceBundle>, Integer, Hash)> get_verification_evidence_with_http_info(id)

```ruby
begin
  # Get the signed evidence bundle
  data, status_code, headers = api_instance.get_verification_evidence_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EvidenceBundle>
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->get_verification_evidence_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The verification id (ver_…). |  |

### Return type

[**EvidenceBundle**](EvidenceBundle.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_verification_screenshot

> File get_verification_screenshot(id)

Download the customer's screenshot

For screenshot proofs only. The image as uploaded (JPEG, PNG or WebP); its SHA-256 is in the `X-Content-SHA256` header and in the evidence bundle.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
id = 'ver_3kQ9mT2xLp8VwR4nYc6b' # String | The verification id (ver_…).

begin
  # Download the customer's screenshot
  result = api_instance.get_verification_screenshot(id)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->get_verification_screenshot: #{e}"
end
```

#### Using the get_verification_screenshot_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(File, Integer, Hash)> get_verification_screenshot_with_http_info(id)

```ruby
begin
  # Download the customer's screenshot
  data, status_code, headers = api_instance.get_verification_screenshot_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => File
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->get_verification_screenshot_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The verification id (ver_…). |  |

### Return type

**File**

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: image/jpeg, image/png, image/webp, application/json


## list_verifications

> <VerificationList> list_verifications(opts)

List verifications

Newest first. Use `next_cursor` as `cursor` for the next page.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
opts = {
  status: AddressProofs::VerificationStatus::PENDING, # VerificationStatus | 
  customer_ref: 'customer_ref_example', # String | 
  limit: 56, # Integer | 
  cursor: 'cursor_example' # String | 
}

begin
  # List verifications
  result = api_instance.list_verifications(opts)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->list_verifications: #{e}"
end
```

#### Using the list_verifications_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VerificationList>, Integer, Hash)> list_verifications_with_http_info(opts)

```ruby
begin
  # List verifications
  data, status_code, headers = api_instance.list_verifications_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VerificationList>
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->list_verifications_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | [**VerificationStatus**](.md) |  | [optional] |
| **customer_ref** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 25] |
| **cursor** | **String** |  | [optional] |

### Return type

[**VerificationList**](VerificationList.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## review_verification

> <Verification> review_verification(id, review_request)

Approve or reject a verification that needs review

For `needs_review` (and `awaiting_payment`) verifications: approving makes it `verified`, rejecting makes it `failed`. A rejection needs a note.

### Examples

```ruby
require 'time'
require 'addressproofs'
# setup authorization
AddressProofs.configure do |config|
  # Configure Bearer authorization: bearerAuth
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = AddressProofs::VerificationsApi.new
id = 'ver_3kQ9mT2xLp8VwR4nYc6b' # String | The verification id (ver_…).
review_request = AddressProofs::ReviewRequest.new({decision: 'approve'}) # ReviewRequest | 

begin
  # Approve or reject a verification that needs review
  result = api_instance.review_verification(id, review_request)
  p result
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->review_verification: #{e}"
end
```

#### Using the review_verification_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Verification>, Integer, Hash)> review_verification_with_http_info(id, review_request)

```ruby
begin
  # Approve or reject a verification that needs review
  data, status_code, headers = api_instance.review_verification_with_http_info(id, review_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Verification>
rescue AddressProofs::ApiError => e
  puts "Error when calling VerificationsApi->review_verification_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The verification id (ver_…). |  |
| **review_request** | [**ReviewRequest**](ReviewRequest.md) |  |  |

### Return type

[**Verification**](Verification.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

