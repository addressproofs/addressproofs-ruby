# AddressProofs::CustomerErased

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **customer_ref** | **String** |  |  |
| **deleted_verifications** | **Integer** |  |  |
| **purged_after_days** | **Integer** |  |  |

## Example

```ruby
require 'addressproofs'

instance = AddressProofs::CustomerErased.new(
  customer_ref: null,
  deleted_verifications: null,
  purged_after_days: null
)
```

