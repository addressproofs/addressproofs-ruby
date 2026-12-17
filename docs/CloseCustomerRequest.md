# AddressProofs::CloseCustomerRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_ref** | **String** | Your reference for the customer: 1-64 characters from A-Z a-z 0-9 . _ : @ / -. Shown to the customer and signed in the statement; don&#39;t put personal data in it. |  |
| **closed_on** | **Date** | The day the relationship ended (YYYY-MM-DD); default today. Not in the future. | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::CloseCustomerRequest.new(
  customer_ref: cust_8213,
  closed_on: null
)
```

