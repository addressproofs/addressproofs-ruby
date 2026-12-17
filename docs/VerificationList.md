# AddressProofs::VerificationList

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **object** | **String** |  |  |
| **data** | [**Array&lt;Verification&gt;**](Verification.md) |  |  |
| **has_more** | **Boolean** |  |  |
| **next_cursor** | **String** |  | [optional] |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::VerificationList.new(
  object: null,
  data: null,
  has_more: null,
  next_cursor: null
)
```

